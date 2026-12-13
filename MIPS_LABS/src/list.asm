# Part 8: A Doubly Linked List.
# Translate each C function below into MIPS, following the calling convention.
# No main in this file: the tests call these labels.
#
# struct node {
#     struct node *next;    // the next node, or NULL at the end
#     struct node *prev;    // the previous node, or NULL at the start
#     char tag;
#     int value;
#     char name[11];        // up to 10 characters, then '\0'
# };
#
# Work out the offset of every field, and the size of the whole struct, before you write
# any code. The tests lay nodes out exactly as a C compiler for MIPS would: each field
# starts at a multiple of its own size, and the struct's size is a multiple of 4.
.text
.globl list_length
.globl count_tag
.globl insert_after
.globl copy_data
.globl swap_data

# int list_length(const struct node *head) {
#     int count = 0;
#     for (const struct node *p = head; p != NULL; p = p->next)
#         count++;
#     return count;
# }
# Arguments: $a0 = head. Returns: $v0.
list_length:
    jr   $ra

# int count_tag(const struct node *tail, char tag) {
#     int count = 0;
#     for (const struct node *p = tail; p != NULL; p = p->prev)
#         if (p->tag == tag)
#             count++;
#     return count;
# }
# Arguments: $a0 = tail, $a1 = tag. Returns: $v0. Walks the list backwards.
count_tag:
    jr   $ra

# void insert_after(struct node *n, struct node *new_node) {
#     new_node->prev = n;
#     new_node->next = n->next;
#     if (n->next != NULL)
#         n->next->prev = new_node;
#     n->next = new_node;
# }
# Arguments: $a0 = n, $a1 = new_node. Returns nothing.
insert_after:
    jr   $ra

# void copy_data(struct node *dst, const struct node *src) {
#     dst->tag = src->tag;
#     dst->value = src->value;
#     char *d = dst->name;
#     const char *s = src->name;
#     while ((*d++ = *s++) != '\0')
#         ;
# }
# Arguments: $a0 = dst, $a1 = src. Returns nothing. Leaves dst->next and dst->prev alone.
copy_data:
    jr   $ra

# void swap_data(struct node *a, struct node *b) {
#     struct node tmp;          // a local variable, so it lives in the stack frame
#     copy_data(&tmp, a);
#     copy_data(a, b);
#     copy_data(b, &tmp);
# }
# Arguments: $a0 = a, $a1 = b. Returns nothing. Must call copy_data, and keep tmp in its
# own stack frame.
swap_data:
    jr   $ra
