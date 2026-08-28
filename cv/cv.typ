// Jackson Loper -- curriculum vitae
// Build with:  typst compile cv.typ
// Watch with:  typst watch cv.typ

// ---------------------------------------------------------------- contact
#let address = ("621 W Summit St", "Ann Arbor, Michigan 48103")
#let phone = "434-981-3983"
#let email = "hloper@gmail.com"

// ---------------------------------------------------------------- styling
#set document(title: "Jackson Loper -- CV", author: "Jackson Loper")
#set page(
  paper: "us-letter",
  margin: (x: 1in, y: 0.8in),
  numbering: "1",
  number-align: center,
)
#set text(font: ("Libertinus Serif", "New Computer Modern"), size: 9.9pt)
#set par(justify: false, leading: 0.53em)

#let section(title) = {
  v(0.45em)
  block(below: 0.4em, text(size: 12.5pt, weight: "medium", title))
  line(length: 100%, stroke: 0.4pt + luma(120))
  v(0.1em)
}

// A row of the "year -- stuff" tables that make up most of this document.
#let entry(when, body) = (
  text(fill: luma(60), when),
  block(body),
)

#let entries(..rows, label-width: 5.2em) = {
  block(inset: (left: 0.15em), grid(
    columns: (label-width, 1fr),
    column-gutter: 0.9em,
    row-gutter: 0.5em,
    ..rows.pos().flatten(),
  ))
}

// ---------------------------------------------------------------- header
#grid(
  columns: (1fr, auto),
  align: (left, right),
  text(size: 9.5pt, address.join(linebreak())),
  text(size: 9.5pt, [#phone #linebreak() #link("mailto:" + email)[#email]]),
)

#v(1.1em)
#align(center, text(size: 20pt, weight: "medium", "Jackson Loper"))
#v(0.8em)

// ---------------------------------------------------------------- body
#section("Education")
#entries(
  entry("2010-2017", [Ph.D. Applied Mathematics at Brown University, advised by Stuart Geman]),
  entry("2004-2009", [B.A. Applied Mathematics at Brown University]),
)

#section("Research Experience")
#entries(
  entry("2020-2025", [Postdoctoral Research Fellow in Statistics at the University of Michigan,
    working with #link("https://regier.stat.lsa.umich.edu/")[Jeffrey Regier]]),
  entry("2017-2020", [Postdoctoral Research Scientist at Columbia University,
    working with Liam Paninski and David Blei]),
  entry("2016", [Ph.D. dissertation: "Theory and Computation for Modern Probabilistic Models"]),
  entry("2011", [Paid internship at Aptima Inc.]),
  entry("2009-2010", [Neuroscience research assistant at Brown University]),
)

#section("Teaching and Mentoring")
#entries(
  entry("2020-2025", [Mentored Ph.D. students in the University of Michigan Statistics department,
    including Declan McNamara and Yash Patel]),
  entry("2019", [Advanced Machine Learning, at Columbia University (co-lecturer)]),
  entry("2019", [Temporary advisor to Ph.D. student Shuonan Chen]),
  entry("2017-2019", [Czar of the Columbia University Machine Learning Reading Group]),
  entry("2013", [Modern Applications of Probability and Statistics, at Brown University]),
)

#section("Grants Won")
#entries(
  entry("2018-2019", [Helped write and was funded by "New statistical machine learning methods for
    fully exploiting heterogeneous, multimodal Human Cell Atlas data," a grant from the Chan
    Zuckerberg Initiative]),
  entry("2013-2015", [Training Grant Fellowship from the National Eye Institute]),
)

#section("Research Skills")
#entries(
  label-width: 6.6em,
  entry("Computational", [C, C++, FORTRAN, Rust, Java, Python/Cython/Numba, R, Matlab, Javascript,
    OpenGL, Docker/swarm, Amazon AWS, TensorFlow, PyTorch, JAX]),
  entry("Mathematical", [Variational inference, simulation-based inference, concentration
    inequalities, statistical identifiability, matrix factorization, optimal transport, stochastic
    differential equations, empirical Bayes, false discovery, causal inference]),
  entry("Bioinformatic", [scATAC-seq, scRNA-seq, spatial transcriptomics, cell-perturbation
    screens, barcoded imaging, and calcium imaging]),
)

#section("Research Interests")
#entries(
  label-width: 6.6em,
  entry("Inference", [Amortized and variational inference with correctness guarantees]),
  entry("Perturbations", [Rigorous treatments of reproducibility and effect signs in
    high-throughput cell-perturbation screens]),
  entry("Multiomics", [Combining data from different experiments to get a better wholistic
    understanding]),
  entry("False Discovery", [Using structure to increase power when testing many statistical
    hypotheses]),
)

#section("Publications")
#block(inset: (left: 0.15em))[
  A complete and current list of publications is maintained at
  #link("https://scholar.google.com/citations?user=4JmKgfkAAAAJ&hl=en")[Google Scholar].
]
