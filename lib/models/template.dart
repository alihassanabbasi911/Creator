/// Data model for a video template
class Template {
  final String id;
  final String title;
  final String category;
  final String thumbnailUrl;
  final String duration;
  final int uses;
  final bool isPremium;
  final double rating;

  const Template({
    required this.id,
    required this.title,
    required this.category,
    required this.thumbnailUrl,
    required this.duration,
    required this.uses,
    this.isPremium = false,
    this.rating = 4.5,
  });
}

/// Dummy template data
const List<Template> dummyTemplates = [
  Template(
    id: 't1',
    title: 'Clean Intro',
    category: 'Business',
    thumbnailUrl: '',
    duration: '0:10',
    uses: 12450,
    rating: 4.8,
  ),
  Template(
    id: 't2',
    title: 'Edu Explainer',
    category: 'Education',
    thumbnailUrl: '',
    duration: '0:30',
    uses: 8930,
    rating: 4.6,
  ),
  Template(
    id: 't3',
    title: 'Meme Format',
    category: 'Comedy',
    thumbnailUrl: '',
    duration: '0:15',
    uses: 25600,
    isPremium: true,
    rating: 4.9,
  ),
  Template(
    id: 't4',
    title: 'Gaming Overlay',
    category: 'Gaming',
    thumbnailUrl: '',
    duration: '0:20',
    uses: 15200,
    rating: 4.7,
  ),
  Template(
    id: 't5',
    title: 'Quote Card',
    category: 'Motivation',
    thumbnailUrl: '',
    duration: '0:08',
    uses: 32100,
    rating: 4.5,
  ),
  Template(
    id: 't6',
    title: 'Tech Showcase',
    category: 'Technology',
    thumbnailUrl: '',
    duration: '0:25',
    uses: 6780,
    rating: 4.4,
  ),
  Template(
    id: 't7',
    title: 'Product Demo',
    category: 'Business',
    thumbnailUrl: '',
    duration: '0:45',
    uses: 9870,
    isPremium: true,
    rating: 4.8,
  ),
  Template(
    id: 't8',
    title: 'Quick Tip',
    category: 'Education',
    thumbnailUrl: '',
    duration: '0:12',
    uses: 18500,
    rating: 4.6,
  ),
  Template(
    id: 't9',
    title: 'Prank Setup',
    category: 'Comedy',
    thumbnailUrl: '',
    duration: '0:30',
    uses: 28900,
    rating: 4.7,
  ),
  Template(
    id: 't10',
    title: 'Streamer Intro',
    category: 'Gaming',
    thumbnailUrl: '',
    duration: '0:15',
    uses: 11200,
    isPremium: true,
    rating: 4.9,
  ),
  Template(
    id: 't11',
    title: 'Daily Affirmation',
    category: 'Motivation',
    thumbnailUrl: '',
    duration: '0:10',
    uses: 21000,
    rating: 4.3,
  ),
  Template(
    id: 't12',
    title: 'App Review',
    category: 'Technology',
    thumbnailUrl: '',
    duration: '0:35',
    uses: 5400,
    rating: 4.5,
  ),
];