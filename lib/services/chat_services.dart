import 'package:supabase_flutter/supabase_flutter.dart';

class ChatService {
  static final ChatService instance = ChatService._();

  ChatService._();

  factory ChatService() => instance;

  final supabase = Supabase.instance.client;

  /// CREATE OR GET CHAT
  Future<String> createOrGetChat({
    required String productId,
    required String sellerId,
  }) async {
    final userId = supabase.auth.currentUser!.id;

    if (userId == sellerId) {
      throw Exception("You cannot chat with your own product");
    }

    final existing = await supabase
        .from('chats')
        .select()
        .eq('product_id', productId)
        .eq('buyer_id', userId)
        .eq('seller_id', sellerId)
        .maybeSingle();

    if (existing != null) {
      return existing['id'];
    }

    final chat = await supabase
        .from('chats')
        .insert({
          'product_id': productId,
          'buyer_id': userId,
          'seller_id': sellerId,
        })
        .select()
        .single();

    return chat['id'];
  }

  /// STREAM MESSAGES
  Stream<List<Map<String, dynamic>>> streamMessages(String chatId) {
    return supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('chat_id', chatId)
        .order('created_at', ascending: true);
  }

  /// SEND MESSAGE
  Future sendMessage({required String chatId, required String message}) async {
    final userId = supabase.auth.currentUser!.id;

    // Insert message WITHOUT receiver_id
    await supabase.from('messages').insert({
      'chat_id': chatId,
      'sender_id': userId,
      'message': message,
    });

    // Update chat with last message
    await supabase
        .from('chats')
        .update({
          'last_message': message,
          'last_message_at': DateTime.now().toIso8601String(),
        })
        .eq('id', chatId);
  }
}
