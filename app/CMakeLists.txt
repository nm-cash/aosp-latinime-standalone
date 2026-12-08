cmake_minimum_required(VERSION 3.22.1)
project(jni_latinime LANGUAGES CXX)

set(JNI_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../aosp-latinime/native/jni")

add_library(jni_latinime SHARED
    ${JNI_DIR}/com_android_inputmethod_keyboard_ProximityInfo.cpp
    ${JNI_DIR}/com_android_inputmethod_latin_BinaryDictionary.cpp
    ${JNI_DIR}/com_android_inputmethod_latin_BinaryDictionaryUtils.cpp
    ${JNI_DIR}/com_android_inputmethod_latin_DicTraverseSession.cpp
    ${JNI_DIR}/jni_common.cpp

    ${JNI_DIR}/src/dictionary/header/header_policy.cpp
    ${JNI_DIR}/src/dictionary/header/header_read_write_utils.cpp
    ${JNI_DIR}/src/dictionary/property/ngram_context.cpp
    ${JNI_DIR}/src/dictionary/structure/dictionary_structure_with_buffer_policy_factory.cpp
    ${JNI_DIR}/src/dictionary/structure/pt_common/bigram/bigram_list_read_write_utils.cpp
    ${JNI_DIR}/src/dictionary/structure/pt_common/dynamic_pt_gc_event_listeners.cpp
    ${JNI_DIR}/src/dictionary/structure/pt_common/dynamic_pt_reading_helper.cpp
    ${JNI_DIR}/src/dictionary/structure/pt_common/dynamic_pt_reading_utils.cpp
    ${JNI_DIR}/src/dictionary/structure/pt_common/dynamic_pt_updating_helper.cpp
    ${JNI_DIR}/src/dictionary/structure/pt_common/dynamic_pt_writing_utils.cpp
    ${JNI_DIR}/src/dictionary/structure/pt_common/patricia_trie_reading_utils.cpp
    ${JNI_DIR}/src/dictionary/structure/pt_common/shortcut/shortcut_list_reading_utils.cpp
    ${JNI_DIR}/src/dictionary/structure/v2/patricia_trie_policy.cpp
    ${JNI_DIR}/src/dictionary/structure/v2/ver2_patricia_trie_node_reader.cpp
    ${JNI_DIR}/src/dictionary/structure/v2/ver2_pt_node_array_reader.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/ver4_dict_buffers.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/ver4_dict_constants.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/ver4_patricia_trie_node_reader.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/ver4_patricia_trie_node_writer.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/ver4_patricia_trie_policy.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/ver4_patricia_trie_reading_utils.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/ver4_patricia_trie_writing_helper.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/ver4_pt_node_array_reader.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/content/dynamic_language_model_probability_utils.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/content/language_model_dict_content.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/content/language_model_dict_content_global_counters.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/content/shortcut_dict_content.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/content/sparse_table_dict_content.cpp
    ${JNI_DIR}/src/dictionary/structure/v4/content/terminal_position_lookup_table.cpp
    ${JNI_DIR}/src/dictionary/utils/buffer_with_extendable_buffer.cpp
    ${JNI_DIR}/src/dictionary/utils/byte_array_utils.cpp
    ${JNI_DIR}/src/dictionary/utils/dict_file_writing_utils.cpp
    ${JNI_DIR}/src/dictionary/utils/file_utils.cpp
    ${JNI_DIR}/src/dictionary/utils/forgetting_curve_utils.cpp
    ${JNI_DIR}/src/dictionary/utils/format_utils.cpp
    ${JNI_DIR}/src/dictionary/utils/mmapped_buffer.cpp
    ${JNI_DIR}/src/dictionary/utils/multi_bigram_map.cpp
    ${JNI_DIR}/src/dictionary/utils/probability_utils.cpp
    ${JNI_DIR}/src/dictionary/utils/sparse_table.cpp
    ${JNI_DIR}/src/dictionary/utils/trie_map.cpp
    ${JNI_DIR}/src/suggest/core/suggest.cpp
    ${JNI_DIR}/src/suggest/core/dicnode/dic_node.cpp
    ${JNI_DIR}/src/suggest/core/dicnode/dic_node_utils.cpp
    ${JNI_DIR}/src/suggest/core/dicnode/dic_nodes_cache.cpp
    ${JNI_DIR}/src/suggest/core/dictionary/dictionary.cpp
    ${JNI_DIR}/src/suggest/core/dictionary/dictionary_utils.cpp
    ${JNI_DIR}/src/suggest/core/dictionary/digraph_utils.cpp
    ${JNI_DIR}/src/suggest/core/dictionary/error_type_utils.cpp
    ${JNI_DIR}/src/suggest/core/layout/additional_proximity_chars.cpp
    ${JNI_DIR}/src/suggest/core/layout/proximity_info.cpp
    ${JNI_DIR}/src/suggest/core/layout/proximity_info_params.cpp
    ${JNI_DIR}/src/suggest/core/layout/proximity_info_state.cpp
    ${JNI_DIR}/src/suggest/core/layout/proximity_info_state_utils.cpp
    ${JNI_DIR}/src/suggest/core/policy/weighting.cpp
    ${JNI_DIR}/src/suggest/core/session/dic_traverse_session.cpp
    ${JNI_DIR}/src/suggest/core/result/suggestion_results.cpp
    ${JNI_DIR}/src/suggest/core/result/suggestions_output_utils.cpp
    ${JNI_DIR}/src/suggest/policyimpl/gesture/gesture_suggest_policy_factory.cpp
    ${JNI_DIR}/src/suggest/policyimpl/typing/scoring_params.cpp
    ${JNI_DIR}/src/suggest/policyimpl/typing/typing_scoring.cpp
    ${JNI_DIR}/src/suggest/policyimpl/typing/typing_suggest_policy.cpp
    ${JNI_DIR}/src/suggest/policyimpl/typing/typing_traversal.cpp
    ${JNI_DIR}/src/suggest/policyimpl/typing/typing_weighting.cpp
    ${JNI_DIR}/src/utils/autocorrection_threshold_utils.cpp
    ${JNI_DIR}/src/utils/char_utils.cpp
    ${JNI_DIR}/src/utils/jni_data_utils.cpp
    ${JNI_DIR}/src/utils/log_utils.cpp
    ${JNI_DIR}/src/utils/time_keeper.cpp

    ${JNI_DIR}/src/dictionary/structure/backward/v402/ver4_dict_buffers.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/ver4_dict_constants.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/ver4_patricia_trie_node_reader.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/ver4_patricia_trie_node_writer.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/ver4_patricia_trie_policy.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/ver4_patricia_trie_reading_utils.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/ver4_patricia_trie_writing_helper.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/ver4_pt_node_array_reader.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/content/bigram_dict_content.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/content/probability_dict_content.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/content/shortcut_dict_content.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/content/sparse_table_dict_content.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/content/terminal_position_lookup_table.cpp
    ${JNI_DIR}/src/dictionary/structure/backward/v402/bigram/ver4_bigram_list_policy.cpp
)

target_include_directories(jni_latinime PRIVATE
    ${JNI_DIR}
    ${JNI_DIR}/src
)

target_compile_options(jni_latinime PRIVATE
    -O2
    -Wno-unused-parameter
    -Wno-unused-function
    -Wno-format-nonliteral
)

find_library(log-lib log)
target_link_options(jni_latinime PRIVATE "-Wl,-z,max-page-size=16384")
target_link_libraries(jni_latinime ${log-lib})
