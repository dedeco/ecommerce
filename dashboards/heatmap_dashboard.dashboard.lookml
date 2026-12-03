- dashboard: heatmap_dashboard
  title: Heatmap Dashboard
  layout: grid
  rows:
  - elements: [Order Status Heatmap, Order Location Heatmap]
    height: 500
  elements:
  - name: Order Status Heatmap
    title: Order Status Heatmap
    model: training_ecommerce
    explore: order_items
    type: looker_grid
    fields: [order_items.created_date, order_items.status, order_items.order_item_count]
    pivots: [order_items.status]
    sorts: [order_items.created_date desc]
    limit: 500
    column_limit: 50
    total: false
    row_total: false
    listen:
      Date: order_items.created_date
      State: users.state
      City: users.city
    note_state: collapsed
    note_display: hover
    note_text: A heatmap of order statuses over time.
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: true
    show_x_axis_ticks: true
    x_axis_scale: auto
    y_axis_scale: auto
    y_axis_reversed: false
    show_null_points: true
    interpolation: linear
    color_application:
      collection_id: 181b0404-5347-43ab-8246-133d1055b2f1
      palette_id: 2f5b3631-5730-42e9-938a-b461b077334c
    series_colors: {}
    show_legend: true
    legend_position: center
    show_value_labels: false
    label_density: 25
    label_type: lab
    font_size: 12
    series_types: {}
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    trellis: ''
    stacking: ''
    limit_displayed_rows: false
    hide_totals: false
    hide_row_totals: false
    y_axes: []
    x_axis_label: Date
    x_axis_zoom: true
    y_axis_zoom: true
    hidden_fields: []
    defaults_version: 1
    series_labels: {}
    show_row_numbers: true
    transpose: false
    truncate_text: true
    size_to_fit: true
    show_sql_query_menu_options: false
    show_drill_overlay: true
    show_datatable: true
    show_comparison: true
    comparison_type: value
    comparison_reverse_colors: false
    show_comparison_label: true
    enable_conditional_formatting: true
    conditional_formatting: [{type: along a scale..., value: !!null '', background_color: !!null '',
        font_color: !!null '', color_application: {collection_id: 181b0404-5347-43ab-8246-133d1055b2f1,
          palette_id: 2f5b3631-5730-42e9-938a-b461b077334c, options: {steps: 5}}, bold: false,
        italic: false, strikethrough: false, fields: [order_items.order_item_count]}]
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
  - name: Order Location Heatmap
    title: Order Location Heatmap
    model: training_ecommerce
    explore: order_items
    type: looker_google_map
    fields: [users.location, order_items.order_item_count]
    sorts: [order_items.order_item_count desc]
    limit: 500
    listen:
      Date: order_items.created_date
      State: users.state
      City: users.city
    map_plot_mode: automagic_heatmap
    heatmap_gridlines: false
    heatmap_gridlines_empty: false
    heatmap_opacity: 0.6
    show_region_field: true
    draw_map_labels_above_data: true
    map_tile_provider: light
    map_position: fit_data
    map_pannable: true
    map_zoomable: true
    map_marker_type: circle
    map_marker_icon_name: default
    map_marker_radius_mode: proportional_value
    map_marker_units: pixels
    map_marker_radius_max: 10
    map_marker_proportional_scale_type: linear
    map_marker_color_mode: fixed
    show_legend: true
    quantize_map_value_colors: false
    reverse_map_value_colors: false
    map_scale_indicator: 'off'
    defaults_version: 1
  filters:
  - name: Date
    title: Date
    type: date_filter
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
  - name: State
    title: State
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: training_ecommerce
    explore: order_items
    listens_to_filters: []
    field: users.state
  - name: City
    title: City
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: training_ecommerce
    explore: order_items
    listens_to_filters: [State]
    field: users.city
