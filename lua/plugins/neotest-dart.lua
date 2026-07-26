-- Fix: run Dart/Flutter tests from the correct project root in a monorepo.
--
-- neotest-dart's `build_spec` returns a run spec WITHOUT a `cwd`, so neotest
-- executes `flutter test` / `dart test` in Neovim's cwd. When nvim is opened at
-- a monorepo root that has no pubspec.yaml (e.g. scale_framework/, with the real
-- packages in sandbox/ and scale_framework/scale_framework/), the command fails
-- with "no pubspec.yaml" and no tests run.
--
-- The adapter already knows how to locate the package root (adapter.root, which
-- walks up looking for pubspec.yaml). We reuse it to set `cwd` per test file, so
-- every package under the opened root runs its tests correctly.
return {
	"nvim-neotest/neotest",
	optional = true,
	opts = function(_, opts)
		local dart = require("neotest-dart")

		if not dart._cwd_patched then
			dart._cwd_patched = true
			local build_spec = dart.build_spec
			dart.build_spec = function(args)
				local spec = build_spec(args)
				if spec and args and args.tree then
					local path = args.tree:data().path
					local root = dart.root(path)
					if root and root ~= "" then
						spec.cwd = root
					end
				end
				return spec
			end
		end

		-- Enable neotest watch (`<leader>tw`) dependency tracking for Dart.
		-- neotest links related files by querying the LSP for symbol definitions,
		-- driven by a per-language treesitter query. Dart ships no default query,
		-- so without this only edits to the test file itself trigger a re-run.
		-- Capturing type/identifier symbols lets dartls resolve imported lib/
		-- sources, so changing them re-runs the dependent tests too.
		opts.watch = opts.watch or {}
		opts.watch.symbol_queries = opts.watch.symbol_queries or {}
		opts.watch.symbol_queries.dart = [[
			(type_identifier) @symbol
			((identifier) @symbol (#not-match? @symbol "^_"))
		]]

		-- Disable neotest's child-process treesitter helper.
		-- It spawns a bare `nvim -u NONE` and makes it `require('nvim-treesitter')`,
		-- but with nvim-treesitter on the `main` branch (parsers under
		-- stdpath('data')/site) the plugin dir is never added to the child's rtp,
		-- so init fails with "module 'nvim-treesitter' not found". That dead
		-- subprocess makes the watch consumer throw before it registers its
		-- BufWritePost autocmd ("Watcher never started"), so saves never re-run.
		-- Forcing parsing in-process (where discovery already works) fixes watch
		-- and removes the recurring error.
		require("neotest.lib").subprocess.init = function() end

		return opts
	end,
}
