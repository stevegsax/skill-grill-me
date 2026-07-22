SKILL_NAME := grill-me
BUILD_DIR  := build
ZIP        := $(SKILL_NAME).zip

# claude.ai caps skill descriptions at 200 characters; the repo SKILL.md carries a longer one
# for Claude Code, so the zipped copy gets this trimmed version injected at build time.
WEB_DESC := Stress-test plans, designs, and ideas via structured interrogation. Use when the user says "grill me", "stress test my plan", or "poke holes in this". Not for code review or debugging.

.PHONY: zip lint clean

zip: $(ZIP)

$(ZIP): SKILL.md
	rm -rf $(BUILD_DIR)
	mkdir -p $(BUILD_DIR)/$(SKILL_NAME)
	cp SKILL.md $(BUILD_DIR)/$(SKILL_NAME)/
	DESC='$(WEB_DESC)' yq --front-matter=process '.description = strenv(DESC)' -i $(BUILD_DIR)/$(SKILL_NAME)/SKILL.md
	test "$$(yq --front-matter=extract '.description | length' $(BUILD_DIR)/$(SKILL_NAME)/SKILL.md)" -le 200
	rm -f $(ZIP)
	cd $(BUILD_DIR) && zip -r ../$(ZIP) $(SKILL_NAME)
	rm -rf $(BUILD_DIR)

lint:
	markdownlint-cli2 "SKILL.md" "README.md"

clean:
	rm -f $(ZIP)
	rm -rf $(BUILD_DIR)
