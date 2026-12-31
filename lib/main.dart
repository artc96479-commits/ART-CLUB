import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const bg=Color(0xFF08070D), panel=Color(0xFF171321), violet=Color(0xFF8053C9), gold=Color(0xFFE1BD72), muted=Color(0xFFB7AFC2);
void main()=>runApp(const ArtClub());
class ArtClub extends StatelessWidget{const ArtClub({super.key});@override Widget build(BuildContext c)=>MaterialApp(debugShowCheckedModeBanner:false,title:'ART CLUB',theme:ThemeData.dark(useMaterial3:true).copyWith(scaffoldBackgroundColor:bg,colorScheme:const ColorScheme.dark(primary:violet,secondary:gold,surface:panel),textTheme:ThemeData.dark(useMaterial3:true).textTheme.apply(fontFamily:'Cairo'),primaryTextTheme:ThemeData.dark(useMaterial3:true).primaryTextTheme.apply(fontFamily:'Cairo')),home:const Shell());}
class Shell extends StatefulWidget{const Shell({super.key});@override State<Shell> createState()=>_ShellState();}
class _ShellState extends State<Shell>{int tab=0;final pages=const [Home(),Rooms(),Discover(),Messages(),Profile()];final names=['الرئيسية','الغرف','اكتشف','الرسائل','حسابي'];final icons=[Icons.home_rounded,Icons.forum_rounded,Icons.explore_rounded,Icons.chat_rounded,Icons.person_rounded];@override Widget build(BuildContext c)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(body:SafeArea(child:IndexedStack(index:tab,children:pages)),bottomNavigationBar:NavigationBar(height:68,backgroundColor:const Color(0xFF100D17),indicatorColor:violet.withValues(alpha: .25),selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:List.generate(5,(i)=>NavigationDestination(icon:Icon(icons[i]),label:names[i])))));}
class Top extends StatelessWidget{final String title,sub;const Top(this.title,this.sub,{super.key});@override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.fromLTRB(17,12,17,16),child:Row(children:[ClipRRect(borderRadius:BorderRadius.circular(12),child:Image.asset('assets/auth/app-logo151.webp',width:44,height:44,fit:BoxFit.cover)),const SizedBox(width:10),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(color:gold,fontWeight:FontWeight.w900,fontSize:18)),Text(sub,style:const TextStyle(color:muted,fontSize:10))])),IconButton(tooltip:'البحث',onPressed:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>const SearchPage())),icon:const Icon(Icons.search,color:gold)),IconButton(tooltip:'الإشعارات',onPressed:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>const NotificationsPage())),icon:const Icon(Icons.notifications_none,color:muted))]));}
class Home extends StatelessWidget {
  const Home({super.key});
  void openRooms(BuildContext c, {String? category}) => Navigator.of(c).push(MaterialPageRoute(builder: (_) => Rooms(initialFilter: category)));
  void openRoom(BuildContext c, String title, String path, String subtitle) =>
      Navigator.of(c).push(MaterialPageRoute(builder: (_) => RoomPreview(title: title, path: path, subtitle: subtitle)));
  void openDiscover(BuildContext c) => Navigator.of(c).push(MaterialPageRoute(builder: (_) => const Discover()));
  @override
  Widget build(BuildContext c) => ListView(children: [
    const Top('ART CLUB', 'مجتمعك • غرفك • أصدقاؤك'),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 15), child: ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Stack(children: [
        Image.asset('assets/backgrounds/vip-royal-hall-v1.png', height: 190, width: double.infinity, fit: BoxFit.cover),
        Container(height: 190, decoration: BoxDecoration(gradient: LinearGradient(colors: [bg.withValues(alpha: .9), bg.withValues(alpha: .28), Colors.transparent]))),
        const Positioned(right: 18, top: 35, child: SizedBox(width: 220, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('أهلاً بك في عالمك', style: TextStyle(color: gold, fontSize: 12)),
          SizedBox(height: 8), Text('مساحتك.. صوتك.. مجتمعك', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
          SizedBox(height: 8), Text('اكتشف الغرف وتواصل مع مجتمع نادي الفن', style: TextStyle(color: Colors.white70, fontSize: 10)),
        ]))),
      ]),
    )),
    const SizedBox(height: 22),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 17), child: Row(children: [
      const Expanded(child: Heading('الغرف المميزة', 'شاهد ما يحدث الآن')),
      TextButton(onPressed: () => openRooms(c), child: const Text('عرض الكل', style: TextStyle(color: gold, fontSize: 10))),
    ])),
    SizedBox(height: 158, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 14), children: [
      _HomeCover(title: 'ليلة عربية', path: 'assets/rooms/covers/lantern.png', tag: 'مميزة', onTap: () => openRoom(c, 'ليلة عربية', 'assets/rooms/covers/lantern.png', 'دردشة عامة • أجواء عربية')),
      _HomeCover(title: 'جلسة قهوة', path: 'assets/rooms/covers/coffee.png', tag: 'اجتماعية', onTap: () => openRoom(c, 'جلسة قهوة', 'assets/rooms/covers/coffee.png', 'تعارف وحديث')),
      _HomeCover(title: 'منصة الموسيقى', path: 'assets/rooms/covers/mic_stage.png', tag: 'موسيقى', onTap: () => openRoom(c, 'منصة الموسيقى', 'assets/rooms/covers/mic_stage.png', 'موسيقى وفنون')),
      _HomeCover(title: 'عالم الياقوت', path: 'assets/rooms/covers/sapphire.png', tag: 'VIP', onTap: () => openRoom(c, 'عالم الياقوت', 'assets/rooms/covers/sapphire.png', 'غرفة مميزة')),
    ])),
    const SizedBox(height: 18),
    const Heading('التصنيفات', 'اختر المساحة المناسبة لك'),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 15), child: Wrap(spacing: 8, runSpacing: 8, children: [
      for (final category in ['الكل', 'دردشة', 'موسيقى', 'تعارف', 'ألعاب'])
        ActionChip(label: Text(category), onPressed: () => openRooms(c, category: category == 'ألعاب' ? 'الكل' : category), backgroundColor: panel, labelStyle: const TextStyle(color: gold), side: BorderSide(color: violet.withValues(alpha: .35))),
    ])),
    const SizedBox(height: 18),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 17), child: Row(children: [
      const Expanded(child: Heading('لوحة الشرف', 'شارات التميز')),
      TextButton(onPressed: () => openDiscover(c), child: const Text('عرض الكل', style: TextStyle(color: gold, fontSize: 10))),
    ])),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: [
      Expanded(child: InkWell(onTap: () => openDiscover(c), child: const BadgeTile('assets/identity/vip-badges157/vip-1.webp', 'VIP'))),
      const SizedBox(width: 8),
      Expanded(child: InkWell(onTap: () => openDiscover(c), child: const BadgeTile('assets/identity/rank-badges171/honor-1.webp', 'الشرف'))),
      const SizedBox(width: 8),
      Expanded(child: InkWell(onTap: () => openDiscover(c), child: const BadgeTile('assets/rooms/ranking/room-top1-v1.webp', 'الأعلى'))),
    ])),
    const SizedBox(height: 25),
    const Center(child: Text('ART CLUB • VOICE COMMUNITY', style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1.2))),
    const SizedBox(height: 15),
  ]);
}
class _HomeCover extends StatelessWidget {
  final String title, path, tag;
  final VoidCallback onTap;
  const _HomeCover({required this.title, required this.path, required this.tag, required this.onTap});
  @override
  Widget build(BuildContext c) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Container(
    width: 140, margin: const EdgeInsets.only(left: 10),
    child: ClipRRect(borderRadius: BorderRadius.circular(16), child: Stack(fit: StackFit.expand, children: [
      Image.asset(path, fit: BoxFit.cover),
      const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Color(0xE9000000)]))),
      Positioned(right: 8, top: 8, child: Text(tag, style: const TextStyle(color: gold, fontSize: 9))),
      Positioned(right: 9, bottom: 9, child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold))),
    ])),
  ));
}
class Heading extends StatelessWidget{final String a,b;const Heading(this.a,this.b,{super.key});@override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.fromLTRB(17,0,17,11),child:Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(a,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16)),Text(b,style:const TextStyle(color:muted,fontSize:10))])),const SizedBox.shrink()]));}
class Cover extends StatelessWidget{final String title,path,tag;const Cover(this.title,this.path,this.tag,{super.key});@override Widget build(BuildContext c)=>Container(width:140,margin:const EdgeInsets.only(left:10),child:ClipRRect(borderRadius:BorderRadius.circular(16),child:Stack(fit:StackFit.expand,children:[Image.asset(path,fit:BoxFit.cover),const DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Colors.transparent,Color(0xE9000000)]))),Positioned(right:8,top:8,child:Text(tag,style:const TextStyle(color:gold,fontSize:9))),Positioned(right:9,bottom:9,child:Text(title,style:const TextStyle(fontWeight:FontWeight.bold)))])));}
class BadgeTile extends StatelessWidget{final String path,label;const BadgeTile(this.path,this.label,{super.key});@override Widget build(BuildContext c)=>Container(height:95,decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(14),border:Border.all(color:gold.withValues(alpha: .2))),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Image.asset(path,height:55,width:55,fit:BoxFit.contain),Text(label,style:const TextStyle(color:gold,fontSize:10))]));}
class Rooms extends StatefulWidget {
  final String? initialFilter;
  const Rooms({super.key, this.initialFilter});
  @override
  State<Rooms> createState() => _RoomsState();
}

class _RoomsState extends State<Rooms> {
  int filter = 0;
  final filters = const ['الكل', 'دردشة', 'تعارف', 'موسيقى', 'غرفي'];

  @override
  void initState() {
    super.initState();
    final requested = widget.initialFilter;
    if (requested != null) {
      final index = filters.indexOf(requested);
      if (index >= 0) filter = index;
    }
  }
  final rooms = const [
    ('ليلة عربية', 'assets/rooms/covers/lantern.png', 'دردشة عامة • أجواء عربية', 'دردشة', true),
    ('جلسة قهوة', 'assets/rooms/covers/coffee.png', 'تعارف وحديث', 'تعارف', true),
    ('منصة الموسيقى', 'assets/rooms/covers/mic_stage.png', 'موسيقى وفنون', 'موسيقى', false),
    ('عالم الياقوت', 'assets/rooms/covers/sapphire.png', 'غرفة مميزة', 'دردشة', true),
  ];

  @override
  Widget build(BuildContext c) {
    final visible = rooms.where((r) => filter == 0 || (filter == 4 ? r.$5 : r.$4 == filters[filter])).toList();
    return ListView(children: [
      const Top('الغرف الصوتية', 'مساحات المجتمع والتواصل'),
      Container(
        margin: const EdgeInsets.fromLTRB(15, 0, 15, 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF38234F), Color(0xFF171321)]), borderRadius: BorderRadius.circular(17), border: Border.all(color: gold.withValues(alpha: .25))),
        child: Row(children: [
          const Icon(Icons.forum_rounded, color: gold, size: 28),
          const SizedBox(width: 10),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('مساحتك في المجتمع', style: TextStyle(color: gold, fontWeight: FontWeight.bold, fontSize: 13)),
            SizedBox(height: 4),
            Text('تصفح الغرف واختر المكان المناسب لك', style: TextStyle(color: muted, fontSize: 9)),
          ])),
          FilledButton.icon(onPressed: () => Navigator.of(c).push(MaterialPageRoute(builder: (_) => const CreateRoomPage())), icon: const Icon(Icons.add_rounded,size:16), label: const Text('إنشاء',style:TextStyle(fontSize:10)), style: FilledButton.styleFrom(backgroundColor:violet,padding:const EdgeInsets.symmetric(horizontal:12))),
        ]),
      ),
      SizedBox(height: 42, child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 7),
        itemBuilder: (_, i) => ChoiceChip(
          label: Text(filters[i]),
          selected: filter == i,
          selectedColor: violet.withValues(alpha: .55),
          backgroundColor: panel,
          labelStyle: TextStyle(color: filter == i ? Colors.white : muted, fontSize: 10),
          side: BorderSide(color: filter == i ? gold.withValues(alpha: .6) : Colors.white10),
          onSelected: (_) => setState(() => filter = i),
        ),
      )),
      const SizedBox(height: 14),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 17), child: Row(children: [
        Expanded(child: Text(filter == 4 ? 'غرفي' : 'الغرف المتاحة', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
        Text(visible.length.toString() + ' غرف', style: const TextStyle(color: muted, fontSize: 10)),
      ])),
      const SizedBox(height: 8),
      if (visible.isEmpty)
        const Padding(padding: EdgeInsets.all(30), child: Center(child: Text('لا توجد غرف في هذا التصنيف حالياً', style: TextStyle(color: muted, fontSize: 11))))
      else
        ...visible.map((r) => RoomRow(r.$1, r.$2, r.$3)),
      const Padding(padding: EdgeInsets.all(18), child: Text('بيانات الغرف تجريبية. إنشاء الغرف والانضمام الفعلي يحتاجان ربط الخادم لاحقاً.', style: TextStyle(color: muted, fontSize: 10))),
    ]);
  }
}

class RoomRow extends StatelessWidget{
 final String title,path,sub;
 const RoomRow(this.title,this.path,this.sub,{super.key});
 @override Widget build(BuildContext c)=>InkWell(onTap:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>RoomPreview(title:title,path:path,subtitle:sub))),borderRadius:BorderRadius.circular(15),child:Container(margin:const EdgeInsets.fromLTRB(15,4,15,7),padding:const EdgeInsets.all(9),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(15)),child:Row(children:[ClipRRect(borderRadius:BorderRadius.circular(11),child:Image.asset(path,width:68,height:68,fit:BoxFit.cover)),const SizedBox(width:11),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),Text(sub,style:const TextStyle(color:muted,fontSize:10)),const Text('عرض الغرفة',style:TextStyle(color:gold,fontSize:10))])),const Icon(Icons.chevron_left,color:gold)])));
}
class RoomPreview extends StatelessWidget{
 final String title,path,subtitle;
 const RoomPreview({super.key,required this.title,required this.path,required this.subtitle});
 void notice(BuildContext c,String s)=>ScaffoldMessenger.of(c).showSnackBar(SnackBar(content:Text('$s • معاينة فقط'),behavior:SnackBarBehavior.floating,backgroundColor:const Color(0xFF302044)));
 @override Widget build(BuildContext c)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:bg,body:Stack(children:[
  Positioned.fill(child:Image.asset(path,fit:BoxFit.cover,opacity:const AlwaysStoppedAnimation(.22))),
  Positioned.fill(child:Container(decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Color(0xDD090711),Color(0xCC090711),Color(0xFF090711)])))),
  SafeArea(child:Column(children:[
   Padding(padding:const EdgeInsets.fromLTRB(15,7,15,10),child:Row(children:[IconButton(onPressed:()=>Navigator.pop(c),icon:const Icon(Icons.arrow_forward_ios,color:Colors.white70,size:18)),Expanded(child:Column(children:[Text(title,style:const TextStyle(fontSize:17,fontWeight:FontWeight.bold,color:gold)),Text('ID: 880039 • غرفة عامة',style:const TextStyle(color:muted,fontSize:10))])),IconButton(onPressed:()=>notice(c,'المزيد من خيارات الغرفة'),icon:const Icon(Icons.more_horiz,color:gold))])),
   Container(margin:const EdgeInsets.symmetric(horizontal:16),padding:const EdgeInsets.symmetric(horizontal:13,vertical:10),decoration:BoxDecoration(color:const Color(0xFF171321).withValues(alpha:.88),borderRadius:BorderRadius.circular(14),border:Border.all(color:gold.withValues(alpha:.3))),child:Row(children:[const Icon(Icons.campaign_rounded,color:gold),const SizedBox(width:9),Expanded(child:Text(subtitle,style:const TextStyle(fontSize:11))),const Icon(Icons.edit_outlined,color:muted,size:17)])),
   const SizedBox(height:17),
   const Row(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(Icons.local_fire_department,color:gold,size:18),SizedBox(width:5),Text('غرفة مميزة • أجواء المجتمع',style:TextStyle(color:gold,fontSize:11,fontWeight:FontWeight.bold))]),
   const SizedBox(height:18),
   Expanded(child:Padding(padding:const EdgeInsets.symmetric(horizontal:17),child:GridView.count(crossAxisCount:4,mainAxisSpacing:16,crossAxisSpacing:10,childAspectRatio:.76,children:List.generate(8,(i)=>_RoomSeat(index:i,occupied:i==0||i==2||i==5))))),
   Container(margin:const EdgeInsets.fromLTRB(14,5,14,12),padding:const EdgeInsets.symmetric(vertical:13,horizontal:10),decoration:BoxDecoration(color:const Color(0xF0181421),borderRadius:BorderRadius.circular(20),border:Border.all(color:violet.withValues(alpha:.35))),child:Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[
    _RoomTool(icon:Icons.mic_off_rounded,label:'المايك',onTap:()=>notice(c,'المايك')),
    _RoomTool(icon:Icons.card_giftcard_rounded,label:'الهدايا',onTap:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>const GiftGallery()))),
    _RoomTool(icon:Icons.emoji_events_rounded,label:'الترتيب',onTap:()=>notice(c,'الترتيب')),
    _RoomTool(icon:Icons.chat_bubble_outline_rounded,label:'الدردشة',onTap:()=>notice(c,'الدردشة')),
    _RoomTool(icon:Icons.settings_rounded,label:'إعدادات',onTap:()=>notice(c,'الإعدادات')),
   ])),
  ])),
 ])));
}
class GiftGallery extends StatefulWidget{
 const GiftGallery({super.key});
 @override State<GiftGallery> createState()=>_GiftGalleryState();
}
class _GiftGalleryState extends State<GiftGallery>{
 int category=0,selected=-1;
 final categories=const ['الكل','ورود','مميزة','ملكية'];
 final gifts=const [
  {'name':'وردة','price':'100','emoji':'🌹','kind':0},{'name':'قلب','price':'250','emoji':'💖','kind':0},{'name':'بالون','price':'500','emoji':'🎈','kind':0},{'name':'هدية','price':'800','emoji':'🎁','kind':0},
  {'name':'تاج','price':'1200','emoji':'👑','kind':1},{'name':'نجمة','price':'1800','emoji':'🌟','kind':1},{'name':'جوهرة','price':'2500','emoji':'💎','kind':1},{'name':'فراشة','price':'3200','emoji':'🦋','kind':1},
  {'name':'قلعة','price':'5000','emoji':'🏰','kind':2},{'name':'سيارة فاخرة','price':'7500','emoji':'🏎️','kind':2},{'name':'يخت ملكي','price':'12000','emoji':'🛥️','kind':2},{'name':'تنين ذهبي','price':'20000','emoji':'🐉','kind':2},
 ];
 @override Widget build(BuildContext c){
  final visible=gifts.where((g)=>category==0||(category==1&&g['kind']==0)||(category==2&&g['kind']==1)||(category==3&&g['kind']==2)).toList();
  return Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:bg,appBar:AppBar(backgroundColor:bg,foregroundColor:Colors.white,title:const Text('معرض الهدايا',style:TextStyle(color:gold,fontWeight:FontWeight.bold)),centerTitle:true),body:Column(children:[
   Container(margin:const EdgeInsets.fromLTRB(15,5,15,15),padding:const EdgeInsets.all(15),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF35204D),Color(0xFF171321)]),borderRadius:BorderRadius.circular(18),border:Border.all(color:gold.withValues(alpha:.35))),child:Row(children:[const Icon(Icons.account_balance_wallet_rounded,color:gold,size:27),const SizedBox(width:10),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('رصيد العملات',style:TextStyle(color:muted,fontSize:11)),Text('111,390',style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.w900))])),Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:8),decoration:BoxDecoration(color:gold.withValues(alpha:.13),borderRadius:BorderRadius.circular(12)),child:const Text('zCoins',style:TextStyle(color:gold,fontWeight:FontWeight.bold)))])),
   SizedBox(height:43,child:ListView.separated(scrollDirection:Axis.horizontal,padding:const EdgeInsets.symmetric(horizontal:14),itemCount:categories.length,separatorBuilder:(_,__)=>const SizedBox(width:8),itemBuilder:(c,i)=>ChoiceChip(label:Text(categories[i]),selected:category==i,selectedColor:violet.withValues(alpha:.55),backgroundColor:panel,labelStyle:TextStyle(color:category==i?Colors.white:muted,fontSize:11),side:BorderSide(color:category==i?gold.withValues(alpha:.65):Colors.white10),onSelected:(_)=>setState(()=>category=i)))),
   const SizedBox(height:12),
   Expanded(child:GridView.builder(padding:const EdgeInsets.fromLTRB(14,2,14,16),itemCount:visible.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:3,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:.78),itemBuilder:(c,i){final g=visible[i];final active=selected==gifts.indexOf(g);return InkWell(onTap:()=>setState(()=>selected=gifts.indexOf(g)),borderRadius:BorderRadius.circular(16),child:Container(padding:const EdgeInsets.all(9),decoration:BoxDecoration(color:active?const Color(0xFF30213F):panel,borderRadius:BorderRadius.circular(16),border:Border.all(color:active?gold:Colors.white10,width:active?1.5:1)),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Text(g['emoji'] as String,style:const TextStyle(fontSize:39)),const SizedBox(height:8),Text(g['name'] as String,style:const TextStyle(fontSize:11,fontWeight:FontWeight.bold),maxLines:1,overflow:TextOverflow.ellipsis),const SizedBox(height:6),Row(mainAxisAlignment:MainAxisAlignment.center,children:[const Icon(Icons.monetization_on_rounded,color:gold,size:14),const SizedBox(width:4),Text(g['price'] as String,style:const TextStyle(color:gold,fontSize:10,fontWeight:FontWeight.bold))])]))); })),
   Container(padding:const EdgeInsets.fromLTRB(16,10,16,16),decoration:const BoxDecoration(color:Color(0xFF12101A),border:Border(top:BorderSide(color:Color(0xFF30263C)))),child:Row(children:[Expanded(child:Text(selected<0?'اختر هدية لعرض تفاصيلها':'تم اختيار ${gifts[selected]['name']} • ${gifts[selected]['price']} zCoins',style:const TextStyle(color:muted,fontSize:11))),const SizedBox(width:10),FilledButton.icon(onPressed:selected<0?null:()=>ScaffoldMessenger.of(c).showSnackBar(const SnackBar(content:Text('هذه معاينة تصميم فقط — لم يتم إرسال أو شراء أي هدية'),behavior:SnackBarBehavior.floating)),style:FilledButton.styleFrom(backgroundColor:violet,foregroundColor:Colors.white),icon:const Icon(Icons.card_giftcard_rounded,size:17),label:const Text('إهداء تجريبي'))])),
  ])));
 }
}
class _RoomSeat extends StatelessWidget{
 final int index;final bool occupied;
 const _RoomSeat({required this.index,required this.occupied});
 @override Widget build(BuildContext c)=>Column(children:[
  Stack(alignment:Alignment.center,children:[
   Container(width:62,height:62,decoration:BoxDecoration(shape:BoxShape.circle,gradient:LinearGradient(colors:occupied?[const Color(0xFF7A55A8),const Color(0xFF281B3D)]:[const Color(0xFF252231),const Color(0xFF15131D)]),border:Border.all(color:occupied?gold.withValues(alpha:.8):Colors.white24,width:1.5),boxShadow:occupied?[BoxShadow(color:violet.withValues(alpha:.3),blurRadius:12)]:[])),
   Icon(occupied?Icons.person_rounded:Icons.add_rounded,color:occupied?Colors.white:muted,size:occupied?29:25),
   if(occupied)Positioned(bottom:-2,right:-4,child:Container(width:20,height:20,decoration:const BoxDecoration(color:Color(0xFF182D4B),shape:BoxShape.circle),child:const Icon(Icons.mic_off,size:12,color:Colors.white70))),
  ]),
  const SizedBox(height:6),
  Text(occupied?'عضو '+(index+1).toString():'مقعد فارغ',maxLines:1,style:const TextStyle(color:Colors.white70,fontSize:9),overflow:TextOverflow.ellipsis),
 ]);
}
class _RoomTool extends StatelessWidget{
 final IconData icon;final String label;final VoidCallback onTap;
 const _RoomTool({required this.icon,required this.label,required this.onTap});
 @override Widget build(BuildContext c)=>InkWell(onTap:onTap,borderRadius:BorderRadius.circular(12),child:Column(mainAxisSize:MainAxisSize.min,children:[Container(width:42,height:42,decoration:BoxDecoration(color:const Color(0xFF292238),borderRadius:BorderRadius.circular(13)),child:Icon(icon,color:gold,size:21)),const SizedBox(height:5),Text(label,style:const TextStyle(color:muted,fontSize:9))]));
}
class Discover extends StatefulWidget {
  const Discover({super.key});
  @override
  State<Discover> createState() => _DiscoverState();
}

class _DiscoverState extends State<Discover> {
  int selectedVip = 1;
  final tiers = const [
    ('VIP 1', 'برونزي', 'مزايا البداية', 'vip-1.webp'),
    ('VIP 2', 'فضي', 'مزايا المجتمع', 'vip-2.webp'),
    ('VIP 3', 'ذهبي', 'مزايا التميز', 'vip-3.webp'),
    ('VIP 4', 'ملكي', 'مزايا النخبة', 'vip-4.webp'),
  ];

  @override
  Widget build(BuildContext c) => ListView(
    padding: const EdgeInsets.only(bottom: 24),
    children: [
      const Top('VIP والمستويات', 'رحلتك نحو التميز في ART CLUB'),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(
            children: [
              Image.asset('assets/backgrounds/vip-royal-hall-v1.png', height: 185, width: double.infinity, fit: BoxFit.cover),
              Container(height: 185, decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.centerRight, end: Alignment.centerLeft, colors: [bg.withValues(alpha: .18), bg.withValues(alpha: .88)]))),
              const Positioned(right: 17, bottom: 18, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('ART CLUB ELITE', style: TextStyle(color: gold, fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.bold)),
                SizedBox(height: 7),
                Text('ارتقِ بمستواك', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
                SizedBox(height: 4),
                Text('اكتشف الشارات ومزايا كل مستوى', style: TextStyle(color: Colors.white70, fontSize: 10)),
              ])),
            ],
          ),
        ),
      ),
      const SizedBox(height: 19),
      const Heading('مستواك الحالي', 'تقدم تجريبي لعرض شكل الواجهة'),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF332044), Color(0xFF191421)]), borderRadius: BorderRadius.circular(18), border: Border.all(color: gold.withValues(alpha: .3))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Image.asset('assets/identity/rank-badges171/honor-1.webp', width: 57, height: 57, fit: BoxFit.contain),
            const SizedBox(width: 10),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('المستوى 05', style: TextStyle(color: gold, fontSize: 16, fontWeight: FontWeight.w900)),
              SizedBox(height: 4),
              Text('عضو مميز • رتبة الشرف', style: TextStyle(color: muted, fontSize: 10)),
            ])),
            const Text('05 / 20', style: TextStyle(color: gold, fontWeight: FontWeight.bold, fontSize: 12)),
          ]),
          const SizedBox(height: 14),
          ClipRRect(borderRadius: BorderRadius.circular(20), child: const LinearProgressIndicator(value: .62, minHeight: 8, backgroundColor: Color(0xFF44364F), valueColor: AlwaysStoppedAnimation(gold))),
          const SizedBox(height: 8),
          const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('620 نقطة', style: TextStyle(color: Colors.white70, fontSize: 10)),
            Text('المتبقي للمستوى التالي: 380', style: TextStyle(color: muted, fontSize: 9)),
          ]),
        ]),
      ),
      const SizedBox(height: 20),
      const Heading('عضويات VIP', 'اختر رتبة لمشاهدة بطاقتها'),
      SizedBox(
        height: 158,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          scrollDirection: Axis.horizontal,
          itemCount: tiers.length,
          separatorBuilder: (_, __) => const SizedBox(width: 9),
          itemBuilder: (context, i) {
            final tier = tiers[i];
            final active = selectedVip == i;
            return InkWell(
              onTap: () => setState(() => selectedVip = i),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: 125,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: active ? const Color(0xFF332342) : panel, borderRadius: BorderRadius.circular(16), border: Border.all(color: active ? gold : Colors.white10, width: active ? 1.5 : 1)),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Image.asset('assets/identity/vip-badges157/' + tier.$4, width: 68, height: 68, fit: BoxFit.contain),
                  const SizedBox(height: 5),
                  Text(tier.$1, style: const TextStyle(color: gold, fontWeight: FontWeight.w900, fontSize: 12)),
                  Text(tier.$2, style: const TextStyle(fontSize: 10)),
                  Text(tier.$3, style: const TextStyle(color: muted, fontSize: 8)),
                ]),
              ),
            );
          },
        ),
      ),
      Container(
        margin: const EdgeInsets.fromLTRB(15, 12, 15, 0),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15), border: Border.all(color: gold.withValues(alpha: .22))),
        child: Row(children: [
          const Icon(Icons.workspace_premium_rounded, color: gold, size: 24),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('مزايا ' + tiers[selectedVip].$1 + ' • ' + tiers[selectedVip].$2, style: const TextStyle(color: gold, fontWeight: FontWeight.bold, fontSize: 12)),
            const SizedBox(height: 4),
            const Text('شارة خاصة • إطار ملف • مظهر مميز', style: TextStyle(color: muted, fontSize: 9)),
          ])),
          const Icon(Icons.chevron_left, color: muted),
        ]),
      ),
      const SizedBox(height: 20),
      const Heading('سلم المستويات', 'شارات التقدم والتقدير'),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, crossAxisSpacing: 7, mainAxisSpacing: 8, childAspectRatio: .82),
          itemBuilder: (_, i) => Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(13), border: Border.all(color: i == 0 ? gold : Colors.white10)),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Image.asset('assets/identity/rank-badges171/honor-' + (i + 1).toString() + '.webp', height: 48, fit: BoxFit.contain),
              Text('رتبة ' + (i + 1).toString(), style: const TextStyle(color: muted, fontSize: 8)),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 17),
      const Padding(padding: EdgeInsets.symmetric(horizontal: 17), child: Text('هذه شاشة معاينة تصميمية؛ المستويات والنقاط والمزايا المعروضة ليست مرتبطة بحساب حقيقي.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 9))),
    ],
  );
}

class Messages extends StatelessWidget{
 const Messages({super.key});
 @override Widget build(BuildContext c)=>ListView(padding:const EdgeInsets.only(bottom:20),children:[
  const Top('الرسائل','محادثاتك وتنبيهات التواصل'),
  Padding(padding:const EdgeInsets.symmetric(horizontal:16),child:Container(padding:const EdgeInsets.symmetric(horizontal:13),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(14),border:Border.all(color:Colors.white10)),child:const Row(children:[Icon(Icons.search,color:muted),SizedBox(width:9),Expanded(child:Text('ابحث في المحادثات',style:TextStyle(color:muted,fontSize:12))),SizedBox(height:43)]))),
  const SizedBox(height:13),
  const _ConversationTile(name:'إدارة نادي الفن',message:'مرحباً بك في مجتمع ART CLUB',time:'10:42',icon:Icons.palette_rounded,unread:'2'),
  const _ConversationTile(name:'مجتمع الأصدقاء',message:'تمت إضافة منشورات جديدة',time:'أمس',icon:Icons.groups_rounded),
  const _ConversationTile(name:'دعم التطبيق',message:'هذه محادثة تجريبية للعرض',time:'الإثنين',icon:Icons.support_agent_rounded),
  const SizedBox(height:18),
  const Center(child:Text('المحادثات المعروضة بيانات تجريبية وليست رسائل حقيقية.',style:TextStyle(color:muted,fontSize:10))),
 ]);
}
class _ConversationTile extends StatelessWidget{
 final String name,message,time;final IconData icon;final String? unread;
 const _ConversationTile({required this.name,required this.message,required this.time,required this.icon,this.unread});
 @override Widget build(BuildContext c)=>InkWell(onTap:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>ChatPage(title:name,initialMessage:message))),child:Container(margin:const EdgeInsets.fromLTRB(14,4,14,7),padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(16),border:Border.all(color:Colors.white.withValues(alpha:.05))),child:Row(children:[Container(width:49,height:49,decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF50336E),Color(0xFF21182F)]),borderRadius:BorderRadius.circular(15)),child:Icon(icon,color:gold,size:24)),const SizedBox(width:11),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(name,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:13)),const SizedBox(height:5),Text(message,style:const TextStyle(color:muted,fontSize:10),maxLines:1,overflow:TextOverflow.ellipsis)])),Column(crossAxisAlignment:CrossAxisAlignment.end,children:[Text(time,style:const TextStyle(color:muted,fontSize:9)),if(unread!=null)Container(margin:const EdgeInsets.only(top:7),padding:const EdgeInsets.symmetric(horizontal:7,vertical:3),decoration:const BoxDecoration(color:violet,shape:BoxShape.circle),child:Text(unread!,style:const TextStyle(fontSize:9,fontWeight:FontWeight.bold)))])])));}
class SearchPage extends StatefulWidget{const SearchPage({super.key});@override State<SearchPage> createState()=>_SearchPageState();}
class _SearchPageState extends State<SearchPage>{
 final controller=TextEditingController();String query='';
 final items=const [('ليلة عربية','غرفة','assets/rooms/covers/lantern.png'),('جلسة قهوة','غرفة','assets/rooms/covers/coffee.png'),('منصة الموسيقى','غرفة','assets/rooms/covers/mic_stage.png'),('عالم الياقوت','غرفة','assets/rooms/covers/sapphire.png'),('كردي','عضو','assets/auth/default-male151.webp')];
 @override void dispose(){controller.dispose();super.dispose();}
 @override Widget build(BuildContext c){final found=items.where((e)=>query.isEmpty||e.$1.contains(query)).toList();return Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:bg,appBar:AppBar(backgroundColor:bg,foregroundColor:Colors.white,title:const Text('البحث',style:TextStyle(color:gold,fontWeight:FontWeight.bold))),body:Column(children:[Padding(padding:const EdgeInsets.all(15),child:TextField(controller:controller,onChanged:(v)=>setState(()=>query=v),decoration:InputDecoration(hintText:'ابحث بالاسم أو رقم ID',hintStyle:const TextStyle(color:muted,fontSize:12),prefixIcon:const Icon(Icons.search,color:gold),filled:true,fillColor:panel,border:OutlineInputBorder(borderRadius:BorderRadius.circular(15),borderSide:BorderSide.none),suffixIcon:IconButton(onPressed:(){controller.clear();setState(()=>query='');},icon:const Icon(Icons.close,color:muted))))),const Padding(padding:EdgeInsets.symmetric(horizontal:17,vertical:5),child:Align(alignment:Alignment.centerRight,child:Text('نتائج مقترحة',style:TextStyle(color:gold,fontWeight:FontWeight.bold)))),Expanded(child:found.isEmpty?const Center(child:Text('لا توجد نتائج مطابقة',style:TextStyle(color:muted))):ListView(children:found.map((e)=>ListTile(leading:ClipRRect(borderRadius:BorderRadius.circular(10),child:Image.asset(e.$3,width:45,height:45,fit:BoxFit.cover)),title:Text(e.$1),subtitle:Text(e.$2,style:const TextStyle(color:muted,fontSize:10)),trailing:const Icon(Icons.chevron_left,color:gold),onTap:()=>e.$2=='غرفة'?Navigator.of(c).push(MaterialPageRoute(builder:(_)=>RoomPreview(title:e.$1,path:e.$3,subtitle:'نتيجة البحث'))):Navigator.of(c).push(MaterialPageRoute(builder:(_)=>const Profile())))).toList()))])));}
}
class NotificationsPage extends StatelessWidget{const NotificationsPage({super.key});@override Widget build(BuildContext c)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:bg,appBar:AppBar(backgroundColor:bg,foregroundColor:Colors.white,title:const Text('الإشعارات',style:TextStyle(color:gold,fontWeight:FontWeight.bold)),actions:[TextButton(onPressed:()=>ScaffoldMessenger.of(c).showSnackBar(const SnackBar(content:Text('تمت معاينة تحديد الكل كمقروء'))),child:const Text('قراءة الكل',style:TextStyle(color:muted,fontSize:11)))]),body:ListView(padding:const EdgeInsets.all(14),children:[const _NoticeTile(icon:Icons.workspace_premium_rounded,title:'مستوى جديد بانتظارك',body:'استكشف شارات التميز ومزايا المستوى.',time:'منذ 10 دقائق',color:gold),const _NoticeTile(icon:Icons.card_giftcard_rounded,title:'هدية المجتمع',body:'تعرّف على مجموعة الهدايا المتاحة في الغرف.',time:'منذ ساعة',color:Color(0xFFE58AC5)),const _NoticeTile(icon:Icons.groups_rounded,title:'مرحباً بك في ART CLUB',body:'ابدأ باستكشاف الغرف والتصنيفات.',time:'أمس',color:Color(0xFF83A9FF)),const SizedBox(height:15),const Center(child:Text('هذه إشعارات تجريبية لعرض التصميم فقط.',style:TextStyle(color:muted,fontSize:10)))])));}
class _NoticeTile extends StatelessWidget{final IconData icon;final String title,body,time;final Color color;const _NoticeTile({required this.icon,required this.title,required this.body,required this.time,required this.color});@override Widget build(BuildContext c)=>Container(margin:const EdgeInsets.only(bottom:10),padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(16),border:Border.all(color:color.withValues(alpha:.2))),child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[Container(width:43,height:43,decoration:BoxDecoration(color:color.withValues(alpha:.13),borderRadius:BorderRadius.circular(13)),child:Icon(icon,color:color)),const SizedBox(width:11),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:12)),const SizedBox(height:5),Text(body,style:const TextStyle(color:muted,fontSize:10)),const SizedBox(height:7),Text(time,style:const TextStyle(color:muted,fontSize:9))]))]));}

class Profile extends StatelessWidget{
  const Profile({super.key});
  void notice(BuildContext c,String label)=>ScaffoldMessenger.of(c).showSnackBar(SnackBar(content:Text('$label • معاينة واجهة فقط'),behavior:SnackBarBehavior.floating,backgroundColor:const Color(0xFF302044)));
  @override Widget build(BuildContext c)=>Container(
    decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Color(0xFF170B29),bg,Color(0xFF08070D)])),
    child:ListView(padding:const EdgeInsets.fromLTRB(16,14,16,28),children:[
      Row(children:[
        const Icon(Icons.arrow_back_ios_new_rounded,color:muted,size:18),
        const Spacer(),
        const Text('الملف الشخصي',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),
        const Spacer(),
        IconButton(onPressed:()=>notice(c,'مشاركة الملف'),icon:const Icon(Icons.ios_share_rounded,color:muted,size:19)),
      ]),
      const SizedBox(height:16),
      Row(crossAxisAlignment:CrossAxisAlignment.center,children:[
        Container(padding:const EdgeInsets.all(3),decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:violet,width:2),boxShadow:[BoxShadow(color:violet.withValues(alpha:.35),blurRadius:16)]),child:ClipOval(child:Image.asset('assets/auth/default-male151.webp',width:91,height:91,fit:BoxFit.cover))),
        const SizedBox(width:13),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Row(children:[const Text('كردي',style:TextStyle(fontSize:23,fontWeight:FontWeight.w900)),const SizedBox(width:8),Container(padding:const EdgeInsets.symmetric(horizontal:9,vertical:4),decoration:BoxDecoration(color:const Color(0xFF15345B),borderRadius:BorderRadius.circular(20),border:Border.all(color:const Color(0xFF4D8AD5))),child:const Text('♂ 119',style:TextStyle(color:Color(0xFF8CC7FF),fontSize:11,fontWeight:FontWeight.bold))),const SizedBox(width:6),const Text('🇪🇬',style:TextStyle(fontSize:16))]),
          const SizedBox(height:9),
          const Wrap(spacing:6,runSpacing:6,children:[
            _ProfilePill(icon:Icons.stars_rounded,label:'25',color:Color(0xFF42B8F4)),
            _ProfilePill(icon:Icons.local_fire_department_rounded,label:'1',color:Color(0xFFE66B72)),
            _ProfilePill(icon:Icons.workspace_premium_rounded,label:'VIP 1',color:Color(0xFFB6A4D8)),
          ]),
        ])),
      ]),
      const SizedBox(height:24),
      InkWell(onTap:()=>notice(c,'نسخ رقم العضوية'),borderRadius:BorderRadius.circular(13),child:Container(padding:const EdgeInsets.symmetric(horizontal:16,vertical:13),decoration:BoxDecoration(color:const Color(0xFF101B31),borderRadius:BorderRadius.circular(13),border:Border.all(color:const Color(0xFF4C82C4),width:1.4)),child:const Row(mainAxisSize:MainAxisSize.min,mainAxisAlignment:MainAxisAlignment.center,children:[Text('ID: 39000876',style:TextStyle(color:Color(0xFF9CCBFF),fontSize:16,fontWeight:FontWeight.w600)),SizedBox(width:15),Icon(Icons.copy_rounded,color:Color(0xFF9CCBFF),size:18)]))),
      const SizedBox(height:24),
      const Row(children:[
        Expanded(child:_ProfileStat(value:'0',label:'أصدقاء')),
        Expanded(child:_ProfileStat(value:'0',label:'الإعجابات')),
        Expanded(child:_ProfileStat(value:'0',label:'يتابع')),
        Expanded(child:_ProfileStat(value:'0',label:'متابعون')),
      ]),
      const SizedBox(height:23),
      Row(children:[
        Expanded(child:_WalletCard(title:'Diamonds',amount:'12240',icon:Icons.diamond_rounded,color:const Color(0xFF40245E),iconColor:const Color(0xFFC47AFF),onTap:()=>notice(c,'الألماس'))),
        const SizedBox(width:9),
        Expanded(child:_WalletCard(title:'zCoins',amount:'111390',icon:Icons.monetization_on_rounded,color:const Color(0xFF3A3018),iconColor:gold,onTap:()=>notice(c,'العملات'))),
      ]),
      const SizedBox(height:14),
      InkWell(onTap:()=>notice(c,'الانضمام إلى وكالة'),borderRadius:BorderRadius.circular(17),child:Container(height:68,padding:const EdgeInsets.symmetric(horizontal:17),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF172D5A),Color(0xFF111B3B)]),borderRadius:BorderRadius.circular(17),border:Border.all(color:const Color(0xFF354A83))),child:const Row(children:[Icon(Icons.groups_2_rounded,color:gold,size:27),SizedBox(width:10),Expanded(child:Text('انضم إلى وكالة',textAlign:TextAlign.center,style:TextStyle(fontSize:17,fontWeight:FontWeight.bold))),Icon(Icons.chevron_left,color:muted)]))),
      const SizedBox(height:16),
      Container(padding:const EdgeInsets.fromLTRB(10,15,10,13),decoration:BoxDecoration(color:const Color(0xFF14131F),borderRadius:BorderRadius.circular(23)),child:Column(children:[
        Row(children:[
          Expanded(child:_ProfileAction(icon:Icons.workspace_premium_rounded,label:'VIP',color:gold,onTap:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>const Discover())))),
          Expanded(child:_ProfileAction(icon:Icons.bar_chart_rounded,label:'المستوى',color:const Color(0xFF4BD59A),onTap:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>const Discover())))),
          Expanded(child:_ProfileAction(icon:Icons.shopping_bag_rounded,label:'المتجر',color:const Color(0xFFFF718A),onTap:()=>notice(c,'المتجر'))),
          Expanded(child:_ProfileAction(icon:Icons.backpack_rounded,label:'الحقيبة',color:const Color(0xFFAD7AFF),count:'3',onTap:()=>notice(c,'الحقيبة'))),
        ]),
        const SizedBox(height:18),
        Align(alignment:Alignment.centerRight,child:_ProfileAction(icon:Icons.favorite_rounded,label:'العلاقات',color:const Color(0xFFFF6E9D),onTap:()=>notice(c,'العلاقات'))),
      ])),
      const SizedBox(height:15),
      Container(padding:const EdgeInsets.symmetric(horizontal:14),decoration:BoxDecoration(color:const Color(0xFF14131F),borderRadius:BorderRadius.circular(22)),child:Column(children:[
        _ProfileMenu(icon:Icons.mic_rounded,label:'غرفتي',color:gold,onTap:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>const Rooms(initialFilter:'غرفي')))),
        _ProfileMenu(icon:Icons.person_rounded,label:'ملفي الشخصي',color:const Color(0xFFB58AFF),onTap:()=>notice(c,'ملفي الشخصي')),
        _ProfileMenu(icon:Icons.workspace_premium_rounded,label:'مزايا العملاء',color:const Color(0xFFFFC96B),onTap:()=>notice(c,'مزايا العملاء')),
        _ProfileMenu(icon:Icons.settings_rounded,label:'الإعدادات',color:const Color(0xFFB58AFF),onTap:()=>Navigator.of(c).push(MaterialPageRoute(builder:(_)=>const SettingsPage())),last:true),
      ])),
      const SizedBox(height:18),
      const Center(child:Text('ART CLUB • PROFILE PREVIEW',style:TextStyle(color:muted,fontSize:9,letterSpacing:1.1))),
    ]),
  );
}
class _ProfilePill extends StatelessWidget{final IconData icon;final String label;final Color color;const _ProfilePill({required this.icon,required this.label,required this.color});@override Widget build(BuildContext c)=>Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:4),decoration:BoxDecoration(gradient:LinearGradient(colors:[color,color.withValues(alpha:.65)]),borderRadius:BorderRadius.circular(18)),child:Row(mainAxisSize:MainAxisSize.min,children:[Icon(icon,size:12,color:Colors.white),const SizedBox(width:4),Text(label,style:const TextStyle(color:Colors.white,fontSize:10,fontWeight:FontWeight.bold))]));}
class _ProfileStat extends StatelessWidget{final String value,label;const _ProfileStat({required this.value,required this.label});@override Widget build(BuildContext c)=>Column(children:[Text(value,style:const TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:3),Text(label,style:const TextStyle(color:muted,fontSize:12))]);}
class _WalletCard extends StatelessWidget{final String title,amount;final IconData icon;final Color color,iconColor;final VoidCallback onTap;const _WalletCard({required this.title,required this.amount,required this.icon,required this.color,required this.iconColor,required this.onTap});@override Widget build(BuildContext c)=>InkWell(onTap:onTap,borderRadius:BorderRadius.circular(18),child:Container(height:82,padding:const EdgeInsets.symmetric(horizontal:12),decoration:BoxDecoration(gradient:LinearGradient(colors:[color.withValues(alpha:.92),color.withValues(alpha:.55)]),borderRadius:BorderRadius.circular(18),border:Border.all(color:iconColor.withValues(alpha:.24))),child:Row(children:[Icon(icon,color:iconColor,size:27),const SizedBox(width:8),Expanded(child:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:12)),Text(amount,style:const TextStyle(fontSize:17,color:Colors.white70,fontWeight:FontWeight.w600))]))])));}
class _ProfileAction extends StatelessWidget{final IconData icon;final String label;final Color color;final String? count;final VoidCallback onTap;const _ProfileAction({required this.icon,required this.label,required this.color,required this.onTap,this.count});@override Widget build(BuildContext c)=>InkWell(onTap:onTap,borderRadius:BorderRadius.circular(15),child:Column(children:[Stack(clipBehavior:Clip.none,children:[Container(width:62,height:62,decoration:BoxDecoration(color:const Color(0xFF242231),borderRadius:BorderRadius.circular(19)),child:Icon(icon,color:color,size:29)),if(count!=null)Positioned(top:-7,right:-4,child:Container(padding:const EdgeInsets.all(5),decoration:const BoxDecoration(color:Color(0xFFE8485C),shape:BoxShape.circle),child:Text(count!,style:const TextStyle(fontSize:10,fontWeight:FontWeight.bold))))]),const SizedBox(height:7),Text(label,style:const TextStyle(color:Colors.white70,fontSize:12))]));}
class _ProfileMenu extends StatelessWidget{final IconData icon;final String label;final Color color;final VoidCallback onTap;final bool last;const _ProfileMenu({required this.icon,required this.label,required this.color,required this.onTap,this.last=false});@override Widget build(BuildContext c)=>InkWell(onTap:onTap,child:Container(height:70,decoration:BoxDecoration(border:Border(bottom:last?BorderSide.none:const BorderSide(color:Color(0xFF282532),width:.8))),child:Row(children:[Icon(Icons.chevron_left,color:muted,size:21),const Spacer(),Text(label,style:const TextStyle(fontSize:16)),const SizedBox(width:13),Container(width:42,height:42,decoration:BoxDecoration(color:const Color(0xFF252033),borderRadius:BorderRadius.circular(14)),child:Icon(icon,color:color,size:22))])));}

class CreateRoomPage extends StatefulWidget {const CreateRoomPage({super.key});@override State<CreateRoomPage> createState()=>_CreateRoomPageState();}
class _CreateRoomPageState extends State<CreateRoomPage>{
 final name=TextEditingController(),description=TextEditingController();String category='دردشة';int seats=8;bool privateRoom=false;
 @override void dispose(){name.dispose();description.dispose();super.dispose();}
 @override Widget build(BuildContext c)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:bg,appBar:AppBar(backgroundColor:bg,title:const Text('إنشاء غرفة',style:TextStyle(color:gold))),body:ListView(padding:const EdgeInsets.all(18),children:[
 Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF38234F),Color(0xFF171321)]),borderRadius:BorderRadius.circular(20)),child:const Text('أنشئ مساحتك الخاصة\nجهّز التفاصيل وشاهد المعاينة قبل الاعتماد.',style:TextStyle(color:gold,fontSize:16,fontWeight:FontWeight.bold))),
 const SizedBox(height:18),const _FieldLabel('اسم الغرفة'),TextField(controller:name,maxLength:28,decoration:_uxInput('مثال: جلسة الأصدقاء',Icons.meeting_room_rounded)),
 const SizedBox(height:12),const _FieldLabel('وصف مختصر'),TextField(controller:description,maxLength:90,maxLines:3,decoration:_uxInput('اكتب نبذة عن الغرفة',Icons.notes_rounded)),
 const SizedBox(height:16),const _FieldLabel('التصنيف'),Wrap(spacing:7,children:['دردشة','تعارف','موسيقى','ألعاب'].map((v)=>ChoiceChip(label:Text(v),selected:category==v,onSelected:(_)=>setState(()=>category=v),selectedColor:violet,backgroundColor:panel)).toList()),
 const SizedBox(height:16),const _FieldLabel('عدد المقاعد'),Wrap(spacing:7,children:[4,6,8,10,12].map((v)=>ChoiceChip(label:Text('$v'),selected:seats==v,onSelected:(_)=>setState(()=>seats=v),selectedColor:violet,backgroundColor:panel)).toList()),
 SwitchListTile(contentPadding:EdgeInsets.zero,title:const Text('غرفة خاصة'),value:privateRoom,activeThumbColor:gold,onChanged:(v)=>setState(()=>privateRoom=v)),
 const SizedBox(height:16),FilledButton.icon(onPressed:(){if(name.text.trim().isEmpty){ScaffoldMessenger.of(c).showSnackBar(const SnackBar(content:Text('اكتب اسم الغرفة أولاً')));return;}showDialog(context:c,builder:(_)=>AlertDialog(backgroundColor:panel,title:const Text('معاينة الغرفة'),content:Text('${name.text.trim()}\n${description.text.trim()}\n$category • $seats مقاعد • ${privateRoom?'خاصة':'عامة'}\n\nمعاينة محلية فقط، لن يتم نشر غرفة.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('تعديل')),FilledButton(onPressed:(){Navigator.pop(c);Navigator.pop(c);},child:const Text('إنهاء'))]));},icon:const Icon(Icons.visibility_rounded),label:const Text('معاينة الغرفة'),style:FilledButton.styleFrom(backgroundColor:violet,padding:const EdgeInsets.all(15)))
 ])));
}
class ChatPage extends StatefulWidget{final String title,initialMessage;const ChatPage({super.key,required this.title,this.initialMessage=''});@override State<ChatPage> createState()=>_ChatPageState();}
class _ChatPageState extends State<ChatPage>{
 final controller=TextEditingController();late final List<String> messages=[widget.initialMessage];
 @override void dispose(){controller.dispose();super.dispose();}
 void send(){final v=controller.text.trim();if(v.isEmpty)return;setState(()=>messages.add(v));controller.clear();}
 @override Widget build(BuildContext c)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:bg,appBar:AppBar(backgroundColor:bg,title:Text(widget.title,style:const TextStyle(color:gold))),body:Column(children:[
 Container(width:double.infinity,color:panel,padding:const EdgeInsets.all(9),child:const Text('محادثة محلية للتجربة فقط • لا يتم إرسال رسائل حقيقية',textAlign:TextAlign.center,style:TextStyle(color:muted,fontSize:10))),
 Expanded(child:messages.where((m)=>m.isNotEmpty).isEmpty?const Center(child:Text('ابدأ المحادثة',style:TextStyle(color:muted))):ListView(padding:const EdgeInsets.all(14),children:messages.where((m)=>m.isNotEmpty).map((m)=>Align(alignment:Alignment.centerRight,child:Container(margin:const EdgeInsets.only(bottom:8),padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:const Color(0xFF302044),borderRadius:BorderRadius.circular(14)),child:Text(m)))).toList())),
 SafeArea(top:false,child:Padding(padding:const EdgeInsets.all(10),child:Row(children:[Expanded(child:TextField(controller:controller,onSubmitted:(_)=>send(),decoration:_uxInput('اكتب رسالة...',Icons.edit_rounded))),IconButton.filled(onPressed:send,icon:const Icon(Icons.send),style:IconButton.styleFrom(backgroundColor:violet))])))
 ])));
}
class SettingsPage extends StatefulWidget{const SettingsPage({super.key});@override State<SettingsPage> createState()=>_SettingsPageState();}
class _SettingsPageState extends State<SettingsPage>{
 bool notifications=true,animations=true;
 @override Widget build(BuildContext c)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:bg,appBar:AppBar(backgroundColor:bg,title:const Text('الإعدادات',style:TextStyle(color:gold))),body:ListView(padding:const EdgeInsets.all(16),children:[
 Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(15)),child:const Text('تفضيلات التطبيق • محلية أثناء الاستخدام فقط',style:TextStyle(color:muted,fontSize:11))),
 SwitchListTile(title:const Text('الإشعارات'),value:notifications,activeThumbColor:gold,onChanged:(v)=>setState(()=>notifications=v)),
 SwitchListTile(title:const Text('الحركات الانتقالية'),value:animations,activeThumbColor:gold,onChanged:(v)=>setState(()=>animations=v)),
 ListTile(leading:const Icon(Icons.lock_outline,color:gold),title:const Text('الخصوصية'),subtitle:const Text('تُفعّل عند ربط الحساب',style:TextStyle(color:muted,fontSize:10))),
 ListTile(leading:const Icon(Icons.help_outline,color:gold),title:const Text('المساعدة والدعم'),onTap:()=>showDialog(context:c,builder:(_)=>const AlertDialog(title:Text('الدعم'),content:Text('سيتم تفعيل الدعم عند ربط خدمات التطبيق.')))),
 ListTile(leading:const Icon(Icons.info_outline,color:gold),title:const Text('عن ART CLUB'),subtitle:const Text('واجهة UX محلية',style:TextStyle(color:muted,fontSize:10)))
 ])));
}
class _FieldLabel extends StatelessWidget{final String text;const _FieldLabel(this.text);@override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.only(bottom:7),child:Text(text,style:const TextStyle(color:gold,fontWeight:FontWeight.bold,fontSize:12)));}
InputDecoration _uxInput(String hint,IconData icon)=>InputDecoration(hintText:hint,hintStyle:const TextStyle(color:muted,fontSize:11),prefixIcon:Icon(icon,color:gold,size:19),filled:true,fillColor:panel,border:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:BorderSide.none),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:const BorderSide(color:Colors.white10)),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:const BorderSide(color:violet,width:1.5)));
