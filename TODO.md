# Fix Pandas Warnings in Mappers

## Tasks
- [x] Fix FutureWarning in mapper_ucpr.py: Cast entity_head and entity_tail columns to str before mapping to avoid dtype incompatibility.
- [x] Fix SettingWithCopyWarning in mapper_cafe.py: Use .loc for assignments to entity_head, entity_tail, and relation.
- [x] Fix FutureWarning in mapper_pgpr.py: Similar to mapper_ucpr.py, cast columns before mapping.
- [x] Fix SettingWithCopyWarning in mapper_cafe.py at line 149: Use .loc for user_entities_df.name assignment.
- [x] Test the fixes by running the script to ensure warnings are resolved.
