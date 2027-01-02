
#define ROKTOK_CAT_FOSSIL "FOSSIL"
#define ROKTOK_CAT_GEODE "GEODE"

#define ROKTOK_CAT_SCAN "SCAN" // fake

#define ROKTOK_CAT_SCAN_ANOMALY "ANOMALY"
#define ROKTOK_CAT_SCAN_GEM "GEM"
#define ROKTOK_CAT_SCAN_OBJECT "OBJECT"
#define ROKTOK_CAT_SCAN_DANGER "DANGER"
#define ROKTOK_CAT_SCAN_SOFT "FRAIL"
#define ROKTOK_CAT_SCAN_HARD "TOUGH"
#define ROKTOK_CAT_SCAN_RARE_METAL "RARE"
#define ROKTOK_CAT_SCAN_FOSSIL "FOSSIL2"
#define ROKTOK_CAT_SCAN_SOLID "SOLID"

#define IS_ROKTOK_INDEXED_TYPE(path) ispath(path, /turf/simulated/wall/auto/asteroid) || ispath(path, /obj/item/fossil) || ispath(path, /obj/geode)


/datum/component/visual_classifier/mining
	display_name = "R0KT0K"
	boot_state = "mining"
	label_mode = CLASSIFIER_LABELS_HOVER
	callout_type = /datum/classifier_callout/mining
	control_types = list(
		/datum/targetable/classifier/power/roktok,
		/datum/targetable/classifier/toggle_labels/roktok,
	)
	category_types = list(
		ROKTOK_CAT_FOSSIL = list(/obj/item/fossil),
		ROKTOK_CAT_GEODE = list(/obj/geode),
		ROKTOK_CAT_SCAN_ANOMALY = list(/turf/simulated/wall/auto/asteroid),
		ROKTOK_CAT_SCAN_GEM = list(/turf/simulated/wall/auto/asteroid),
		ROKTOK_CAT_SCAN_OBJECT = list(/turf/simulated/wall/auto/asteroid),
		ROKTOK_CAT_SCAN_DANGER = list(/turf/simulated/wall/auto/asteroid),
		ROKTOK_CAT_SCAN_SOFT = list(/turf/simulated/wall/auto/asteroid),
		ROKTOK_CAT_SCAN_HARD = list(/turf/simulated/wall/auto/asteroid),
		ROKTOK_CAT_SCAN_RARE_METAL = list(/turf/simulated/wall/auto/asteroid),
		ROKTOK_CAT_SCAN_FOSSIL = list(/turf/simulated/wall/auto/asteroid),
		ROKTOK_CAT_SCAN_SOLID = list(/turf/simulated/wall/auto/asteroid),
		// last
		ROKTOK_CAT_SCAN = list(/turf/simulated/wall/auto/asteroid),
	)
	filter_order = list(ROKTOK_CAT_FOSSIL, ROKTOK_CAT_GEODE, ROKTOK_CAT_SCAN)

	projection_types = list(
		ROKTOK_CAT_FOSSIL = /obj/overlay/classifier_projection,
		ROKTOK_CAT_GEODE = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_ANOMALY = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_GEM = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_OBJECT = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_DANGER = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_SOFT = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_HARD = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_RARE_METAL = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_FOSSIL = /obj/overlay/classifier_projection,
		ROKTOK_CAT_SCAN_SOLID = /obj/overlay/classifier_projection,
	)

	var/tmp/list/unindexed_categories
	var/asteroid_analysis = TRUE

	build_rules()
		..()
		src.unindexed_categories = list()
		for (var/atom/movable/path as anything in src.categories_by_type)
			var/category = src.categories_by_type[path]
			if (category && !IS_ROKTOK_INDEXED_TYPE(path))
				src.unindexed_categories[category] = TRUE


	scan_view(category)
		if (isnull(src.categories_by_type))
			src.build_rules()
		if (category ? src.unindexed_categories[category] : length(src.unindexed_categories))
			return ..()
		return src.indexed_view(global.classifier_registry.asteroid_index)

	classify(atom/target)
		. = ..()
		if (. != ROKTOK_CAT_SCAN)
			return
		if (!istype(target, /turf/simulated/wall/auto/asteroid))
			return

		var/turf/simulated/wall/auto/asteroid/AST = target

		// TODO: Set classifer cat directly on the asteroid event
		switch(AST.event?.scan_decal)
			if("scan-anom")
				return ROKTOK_CAT_SCAN_ANOMALY
			if("scan-gem")
				return ROKTOK_CAT_SCAN_GEM
			if("scan-object")
				return ROKTOK_CAT_SCAN_OBJECT
			if("scan-danger")
				return ROKTOK_CAT_SCAN_DANGER
			if("scan-soft")
				return ROKTOK_CAT_SCAN_SOFT
			if("scan-hard")
				return ROKTOK_CAT_SCAN_HARD
			if("scan-rare_metal")
				return ROKTOK_CAT_SCAN_RARE_METAL
			if("scan-fossil")
				return ROKTOK_CAT_SCAN_FOSSIL
			if("scan-solid")
				return ROKTOK_CAT_SCAN_SOLID

// 		switch(AST.event?.scan_decal)
// 			if("scan-anom")
// 				label_type = /datum/classifier_marker/asteroid/anomaly
// 			if("scan-gem")
// 				label_type = /datum/classifier_marker/asteroid/gem
// 			if("scan-object")
// 				label_type = /datum/classifier_marker/asteroid/object
// 			if("scan-danger")
// 				label_type = /datum/classifier_marker/asteroid/danger
// 			if("scan-soft")
// 				label_type = /datum/classifier_marker/asteroid/soft
// 			if("scan-hard")
// 				label_type = /datum/classifier_marker/asteroid/hard
// 			if("scan-rare_metal")
// 				label_type = /datum/classifier_marker/asteroid/rare_metal
// 			if("scan-fossil")
// 				label_type = /datum/classifier_marker/asteroid/fossil
// 			if("scan-solid")
// 				label_type = /datum/classifier_marker/asteroid/solid

/datum/classifier_callout/mining








/image/classifier_frame/mining
	icon = 'icons/effects/classifier_roktok_brackets.dmi'

/datum/classifier_marker/asteroid
	image_type = /image/classifier_frame/mining

// /datum/classifier_marker/asteroid/anomaly
// 	hover_hint_state = "scan-anom"
// /datum/classifier_marker/asteroid/gem
// 	hover_hint_state = "scan-gem"
// /datum/classifier_marker/asteroid/object
// 	hover_hint_state = "scan-object"
// /datum/classifier_marker/asteroid/danger
// 	hover_hint_state = "scan-danger"
// /datum/classifier_marker/asteroid/soft
// 	hover_hint_state = "scan-soft"
// /datum/classifier_marker/asteroid/hard
// 	hover_hint_state = "scan-hard"
// /datum/classifier_marker/asteroid/rare_metal
// 	hover_hint_state = "scan-rare_metal"
// /datum/classifier_marker/asteroid/fossil
// 	hover_hint_state = "scan-fossil"
// /datum/classifier_marker/asteroid/solid
// 	hover_hint_state = "scan-solid"

/datum/targetable/classifier/power/roktok
	icon_state = "roktok_survey"
	standby_icon_state = "roktok_standby"

/datum/targetable/classifier/toggle_labels/roktok
	icon_state = "roktok_labels"
