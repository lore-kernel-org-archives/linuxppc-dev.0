Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98013606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 03:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PanRDYe5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvtv35n6Sz2xlk;
	Thu, 24 Dec 2026 14:02:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798081327;
	cv=none; b=U6zHbO8dqRNpfy2fj01LWi6Cafn2nJDTnyaf5XFCQZJRucvDqqu2D3pipjInaQVrVUI7LKEhyksqd5/ppun48JV+np1lOvHcr741jSnu1qPBic6SLhA09/k70QqKx5Rzk39aqNCGMg8F2xAgDKL9iRGqD29f0IekBuEh8w/+Rmv4Gu/Oan9plvuELHKfTOX+Pcg/0Pl5ICy4PV764r48bVqhEXbQtz3IkM66cwaml7Bkkp14++1pxswKlgWyJdyC1VuNDKXU18vV//7phpB2oXpPaGnoLGBl5ytJE+it5P1rqLux2idlRB1V0wIoxUh0AyXt67bp1bcoc5o8350Ekg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798081327; c=relaxed/relaxed;
	bh=ECd7oS7gY7SFH3cdVaO0ioreVVnzHfD7IsQFC6HQp7k=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=YiSTEWIE4RC+d/xBxBWrtbqo85HWW0EXLZ+ucmz5izyhkYCb+GZnLshmQ5EXbUn7+VU/NbIH8KNqmBkVeWE6iezFdufzfwuJTFUmVJp8xumVRHh9BMFsUchM0rs33hNZqnYEV/rmad6lIZlPHvu9fNtjAASlRERTQenPi8RNIazPYmP8KVAOZcGQcYWvzn6sOVDQHGUSf7wJjou/xaoshpW121rRValEXpWj9HyXBhoyiXZ4PjgfxzsydZn3lDctcnbaWu3o6M3ftbnsYlKTO0MQX92qPKOmdLS9vMOW2F4AUWpekvvk+NEyiKpo83Q0g3zfgaGv4K26jWlVK565+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PanRDYe5; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PanRDYe5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvtv30qP5z2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 14:02:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5C17429DB;
	Thu, 24 Dec 2026 03:02:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A561F000D9;
	Thu, 24 Dec 2026 03:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798081324;
	bh=ECd7oS7gY7SFH3cdVaO0ioreVVnzHfD7IsQFC6HQp7k=;
	h=From:To:Cc:Subject:Date;
	b=PanRDYe5FVxC/6Hco8p39CtZt2fk7SDqs3lRrt3b116HE9IwNDCFsAohdxS1vDhB5
	 NbVm7vBhGGSNhEJATlT4f4ZwX67AmX5DgA0zQanMp6Luc081Uh0EXVyC7fs1Y+FDEq
	 n/4QnhH8owvrOENuuG2sQWQrRtd7DS6vNZ5zV8mLyP5C58cbsYPHz7EwcChooWZrwI
	 QR3gUHARz8UQ4PiZy0XP6kP3ZNJe2VNTpImMsq85le7qQjRKZM3rFhNfV6I5xMn5vI
	 eTZCaQwSyeu4qh/5/n59FHtLrogrXdcUfWdclGezsBccdKvdbSIzZsZQj7PHxmmBAe
	 spjgkT61Vv8GA==
From: Eric Biggers <ebiggers@kernel.org>
To: netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	linuxppc-dev@lists.ozlabs.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH net] net: kunit: align build_skb() sizes in gso_test_func()
Date: Wed, 23 Dec 2026 19:00:47 -0800
Message-ID: <20261224030047.407161-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gso_test_func() passes misaligned frag_size values to build_skb(), which
places the skb_shared_info at a misaligned address.  This causes a crash
in frag_list_non_uniform_sg on ppc64le due to a misaligned access fault
when executing atomic_inc(&skb_shinfo(skb)->dataref).

Fix this by using SKB_HEAD_ALIGN() to compute the aligned frag_size
needed for the data and struct skb_shared_info.

The two misaligned build_skb() calls were introduced by
commit b3098d32ed6e ("net: add skb_segment kunit test") and
commit 4688ecb1385f ("net: expand skb_segment unit test with frag_list
coverage").  The crash was later exposed by
commit 7d02a2b23764 ("net: test the skb layouts skb_segment() refuses").

Fixes: b3098d32ed6e ("net: add skb_segment kunit test")
Fixes: 4688ecb1385f ("net: expand skb_segment unit test with frag_list coverage")
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 net/core/net_test.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6d7f8..ef696305e2281 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -374,7 +374,6 @@ KUNIT_ARRAY_PARAM(gso_test, cases, gso_test_case_to_desc);
 
 static void gso_test_func(struct kunit *test)
 {
-	const int shinfo_size = SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
 	struct sk_buff *skb, *segs, *cur, *next, *last;
 	const struct gso_test_case *tcase;
 	netdev_features_t features;
@@ -388,7 +387,8 @@ static void gso_test_func(struct kunit *test)
 	} else {
 		page = alloc_page(GFP_KERNEL);
 		KUNIT_ASSERT_NOT_NULL(test, page);
-		skb = build_skb(page_address(page), sizeof(hdr) + tcase->linear_len + shinfo_size);
+		skb = build_skb(page_address(page),
+				SKB_HEAD_ALIGN(sizeof(hdr) + tcase->linear_len));
 	}
 	KUNIT_ASSERT_NOT_NULL(test, skb);
 	__skb_put(skb, sizeof(hdr) + tcase->linear_len);
@@ -429,7 +429,7 @@ static void gso_test_func(struct kunit *test)
 				page = alloc_page(GFP_KERNEL);
 				KUNIT_ASSERT_NOT_NULL(test, page);
 				frag_skb = build_skb(page_address(page),
-						     frag_size + shinfo_size);
+						     SKB_HEAD_ALIGN(frag_size));
 			}
 			KUNIT_ASSERT_NOT_NULL(test, frag_skb);
 			__skb_put(frag_skb, frag_size);

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.56.1


