-- ScholarResearch 论文数据库种子数据
-- 创建数据库
CREATE DATABASE IF NOT EXISTS scholar_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE scholar_db;

-- 论文表：存储论文元数据
CREATE TABLE IF NOT EXISTS papers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    authors VARCHAR(500) NOT NULL,
    year INT NOT NULL,
    journal VARCHAR(200) NOT NULL,
    doi VARCHAR(200),
    abstract TEXT,
    citations INT DEFAULT 0,
    keywords VARCHAR(500),
    field VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 学者表：存储研究者信息
CREATE TABLE IF NOT EXISTS researchers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    institution VARCHAR(200) NOT NULL,
    field VARCHAR(100) NOT NULL,
    h_index INT DEFAULT 0,
    total_papers INT DEFAULT 0,
    total_citations INT DEFAULT 0,
    email VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ===== 论文种子数据 =====
INSERT INTO papers (title, authors, year, journal, doi, abstract, citations, keywords, field) VALUES
('Attention Is All You Need', 'Vaswani, Ashish; Shazeer, Noam; Parmar, Niki; Uszkoreit, Jakob; Jones, Llion; Gomez, Aidan N.; Kaiser, Łukasz; Polosukhin, Illia', 2017, 'NeurIPS', '10.5555/3295222.3295349', 'The dominant sequence transduction models are based on complex recurrent or convolutional neural networks in an encoder-decoder configuration. The best performing models also connect the encoder and decoder through an attention mechanism. We propose a new simple network architecture, the Transformer, based solely on attention mechanisms, dispensing with recurrence and convolutions entirely.', 138000, 'Transformer, Attention, Deep Learning, NLP', 'Artificial Intelligence'),

('BERT: Pre-training of Deep Bidirectional Transformers for Language Understanding', 'Devlin, Jacob; Chang, Ming-Wei; Lee, Kenton; Toutanova, Kristina', 2019, 'NAACL-HLT', '10.18653/v1/N19-1423', 'We introduce a new language representation model called BERT, which stands for Bidirectional Encoder Representations from Transformers. Unlike recent language representation models, BERT is designed to pre-train deep bidirectional representations from unlabeled text by jointly conditioning on both left and right context in all layers.', 105000, 'BERT, Pre-training, NLP, Language Model', 'Artificial Intelligence'),

('Deep Residual Learning for Image Recognition', 'He, Kaiming; Zhang, Xiangyu; Ren, Shaoqing; Sun, Jian', 2016, 'CVPR', '10.1109/CVPR.2016.90', 'Deeper neural networks are more difficult to train. We present a residual learning framework to ease the training of networks that are substantially deeper than those used previously.', 210000, 'ResNet, Deep Learning, Computer Vision, CNN', 'Artificial Intelligence'),

('Generative Adversarial Nets', 'Goodfellow, Ian; Pouget-Abadie, Jean; Mirza, Mehdi; Xu, Bing; Warde-Farley, David; Ozair, Sherjil; Courville, Aaron; Bengio, Yoshua', 2014, 'NeurIPS', '10.5555/2969033.2969125', 'We propose a new framework for estimating generative models via an adversarial process, in which we simultaneously train two models: a generative model G that captures the data distribution, and a discriminative model D that estimates the probability that a sample came from the training data rather than G.', 85000, 'GAN, Generative Model, Deep Learning, Adversarial', 'Artificial Intelligence'),

('Language Models are Few-Shot Learners (GPT-3)', 'Brown, Tom B.; Mann, Benjamin; Ryder, Nick; Subbiah, Melanie; Kaplan, Jared; Dhariwal, Prafulla; ...; Amodei, Dario', 2020, 'NeurIPS', '10.5555/3495724.3495883', 'Recent work has demonstrated substantial gains on many NLP tasks and benchmarks by pre-training on a large corpus of text followed by fine-tuning on a specific task. We show that scaling up language models greatly improves task-agnostic, few-shot performance.', 42000, 'GPT-3, Few-Shot Learning, Language Model, Scaling', 'Artificial Intelligence'),

('An Image is Worth 16x16 Words: Transformers for Image Recognition at Scale (ViT)', 'Dosovitskiy, Alexey; Beyer, Lucas; Kolesnikov, Alexander; Weissenborn, Dirk; Zhai, Xiaohua; Unterthiner, Thomas; ...; Houlsby, Neil', 2021, 'ICLR', '10.48550/arXiv.2010.11929', 'While the Transformer architecture has become the de-facto standard for natural language processing tasks, its applications to computer vision remain limited. We show that this reliance on CNNs is not necessary and a pure transformer applied directly to sequences of image patches can perform very well on image classification tasks.', 48000, 'ViT, Vision Transformer, Computer Vision, Self-Attention', 'Artificial Intelligence'),

('CLIP: Learning Transferable Visual Models From Natural Language Supervision', 'Radford, Alec; Kim, Jong Wook; Hallacy, Chris; Ramesh, Aditya; Goh, Gabriel; Agarwal, Sandhini; ...; Sutskever, Ilya', 2021, 'ICML', '10.48550/arXiv.2103.00020', 'State-of-the-art computer vision systems are trained to predict a fixed set of predetermined object categories. Learning directly from raw text about images is a promising alternative which leverages a much broader source of supervision.', 22000, 'CLIP, Multimodal, Vision-Language, Zero-Shot', 'Artificial Intelligence'),

('CRISPR-Cas9 Structures and Mechanisms', 'Jiang, Fuguo; Doudna, Jennifer A.', 2017, 'Annual Review of Biophysics', '10.1146/annurev-biophys-062215-010822', 'The CRISPR-Cas9 system has revolutionized the field of genome engineering. This review describes the molecular mechanisms of CRISPR-Cas9, including target recognition, conformational changes, and DNA cleavage.', 3800, 'CRISPR, Genome Editing, Cas9, Molecular Biology', 'Biology'),

('mRNA Vaccine Technology for Infectious Diseases', 'Pardi, Norbert; Hogan, Michael J.; Porter, Frederick W.; Weissman, Drew', 2018, 'Nature Reviews Drug Discovery', '10.1038/nrd.2017.243', 'mRNA vaccines represent a promising alternative to conventional vaccine approaches because of their high potency, capacity for rapid development, and potential for low-cost manufacture and safe administration.', 5200, 'mRNA Vaccine, Immunology, Drug Delivery, Infectious Disease', 'Biology'),

('Climate Change 2023: Synthesis Report', 'IPCC', 2023, 'IPCC', '10.59327/IPCC/AR6-9789291691647', 'This Synthesis Report of the IPCC Sixth Assessment Report summarizes the state of knowledge of climate change, its widespread impacts and risks, and climate change mitigation and adaptation.', 12000, 'Climate Change, IPCC, Global Warming, Policy', 'Environmental Science'),

('Quantum Supremacy Using a Programmable Superconducting Processor', 'Arute, Frank; Arya, Kunal; Babbush, Ryan; Bacon, Dave; Bardin, Joseph C.; Barends, Rami; ...; Martinis, John M.', 2019, 'Nature', '10.1038/s41586-019-1666-5', 'The promise of quantum computers is that certain computational tasks might be executed exponentially faster on a quantum processor than on a classical processor. We report the use of a processor with 53 programmable superconducting qubits to perform random circuit sampling.', 9500, 'Quantum Computing, Superconducting, Qubit', 'Physics'),

('Graph Neural Networks: A Review of Methods and Applications', 'Zhou, Jie; Cui, Ganqu; Hu, Shengding; Zhang, Zhengyan; Yang, Cheng; Liu, Zhiyuan; Wang, Lifeng; Li, Changcheng; Sun, Maosong', 2020, 'AI Open', '10.1016/j.aiopen.2021.01.001', 'Graph Neural Networks (GNNs) are neural models that capture the dependence of graphs via message passing between the nodes of graphs. In this survey, we provide a comprehensive overview of graph neural networks.', 18000, 'GNN, Graph Neural Network, Deep Learning, Survey', 'Artificial Intelligence'),

('Denoising Diffusion Probabilistic Models', 'Ho, Jonathan; Jain, Ajay; Abbeel, Pieter', 2020, 'NeurIPS', '10.5555/3495724.3496358', 'We present high quality image synthesis results using diffusion probabilistic models, a class of latent variable models inspired by considerations from nonequilibrium thermodynamics.', 25000, 'Diffusion Model, Generative Model, Image Synthesis', 'Artificial Intelligence'),

('AlphaFold: A Solution to a 50-Year-Old Grand Challenge in Biology', 'Jumper, John; Evans, Richard; Pritzel, Alexander; Green, Tim; Figurnov, Michael; Ronneberger, Olaf; ...; Hassabis, Demis', 2021, 'Nature', '10.1038/s41586-021-03819-2', 'Proteins are essential to life, and understanding their structure can facilitate a mechanistic understanding of their function. The AlphaFold architecture is able to predict protein structures with atomic accuracy.', 28000, 'AlphaFold, Protein Folding, Deep Learning, Structural Biology', 'Biology'),

('A Survey of Large Language Models', 'Zhao, Wayne Xin; Zhou, Kun; Li, Junyi; Tang, Tianyi; Wang, Xiaolei; Hou, Yupeng; ...; Wen, Ji-Rong', 2023, 'arXiv', '10.48550/arXiv.2303.18223', 'We review the recent advances of large language models by introducing the background, key findings, and mainstream techniques. We focus on the pre-training, adaptation tuning, utilization, and capacity evaluation of LLMs.', 8500, 'LLM, Survey, Language Model, NLP, Scaling', 'Artificial Intelligence');

-- ===== 学者种子数据 =====
INSERT INTO researchers (name, institution, field, h_index, total_papers, total_citations, email) VALUES
('Geoffrey Hinton', 'University of Toronto', 'Artificial Intelligence', 184, 270, 580000, 'hinton@cs.toronto.edu'),
('Yoshua Bengio', 'University of Montreal', 'Artificial Intelligence', 178, 500, 520000, 'bengio@umontreal.ca'),
('Yann LeCun', 'Meta AI / NYU', 'Artificial Intelligence', 156, 400, 400000, 'yann@meta.com'),
('Fei-Fei Li', 'Stanford University', 'Artificial Intelligence', 142, 300, 250000, 'feifeili@stanford.edu'),
('Andrew Ng', 'Stanford University / DeepLearning.AI', 'Artificial Intelligence', 165, 250, 350000, 'andrew@deeplearning.ai'),
('Demis Hassabis', 'DeepMind / Google', 'Artificial Intelligence', 95, 150, 150000, 'demis@google.com'),
('Jennifer Doudna', 'UC Berkeley', 'Biology', 130, 300, 220000, 'doudna@berkeley.edu'),
('Emmanuelle Charpentier', 'Max Planck Institute', 'Biology', 95, 200, 120000, 'charpentier@mpi.de'),
('John M. Martinis', 'UC Santa Barbara', 'Physics', 75, 180, 85000, 'martinis@ucsb.edu'),
('Jie Zhou', 'Tsinghua University', 'Artificial Intelligence', 45, 80, 18000, 'zhoujie@tsinghua.edu.cn');
