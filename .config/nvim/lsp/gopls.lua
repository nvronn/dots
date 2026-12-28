return {
	settings = {
		gopls = {
			usePlaceholders = true,
			staticcheck = true,
			analyses = {
				unusedparams = true,
				shadow = true,
			},
			hoverKind = "FullDocumentation",
			linksInHover = true,
			hints = {
				assignVariableTypes = true,
				compositeLiteralFields = true,
				compositeLiteralTypes = true,
				constantValues = true,
				functionTypeParameters = true,
				parameterNames = true,
				rangeVariableTypes = true,
			},
		},
	},
}
