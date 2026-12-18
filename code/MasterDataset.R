library(DT)

datatable(
  catch_data_final,
  caption = "Table 1. Clean Master Dataset",
  rownames = FALSE,
  filter = "top",
  options = list(
    pageLength = 15,
    scrollX = TRUE,
    autoWidth = TRUE
  )
)

saveWidget(
  datatable(
    catch_data_final,
    caption = "Table 1. Clean Master Dataset",
    rownames = FALSE,
    filter = "top",
    options = list(
      pageLength = 15,
      scrollX = TRUE,
      autoWidth = TRUE
    )
  ),
  file = "outputs/clean_master_dataset.html",
  selfcontained = TRUE
)

