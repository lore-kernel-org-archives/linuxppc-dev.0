Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F76606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 21:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvzP/2WN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjvlF5fsbz2xSF;
	Tue, 08 Dec 2026 08:05:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::f33"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796677545;
	cv=none; b=LGPtbIB4byl6zeZBrB0zd/T2PjCQNaUVn2kYm/wQGG751ho8ju3WwsNqe+5Os6+71o1nWbrtIhjgacare6oa6KaVGp1NABr0dq//3wbKO4YNJb0K7QCu49GR2AHzR0vcr7EOZvObRl3Zohr+QvEPG15MUzfYiWkRyrNFJ7pw4RzPr+V5Q3VhraJN8/9wuHRnoNi2qJq3TsYD5RiP/SZpHOvCGf7u1lHtJZIUiOio2/xgRmpqzZ9glHIY2XTqOWqWgMObGSzGPlFtcI5ky6xmTXTlvR6SD9BFebdxkdDvifHUyVsw6+ELhNBF3dIA4TKtOhtoymHfK2+EJ5nxp3omGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796677545; c=relaxed/relaxed;
	bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=bmADl6arPoidx2PwdFDZHEYQkYkdP4No/2GrnZ5RcAXgseq37EukdJVQILFmzUSF79I9X7yOm+9gE+rkoKgfHfFgkEvXJj974RMhwAH2VOodpA4zZdOxnUVYf9fwGRs9D+ykL54A/LRXLDl5NSHn68XQ3peYXnwXMC4HglmfVnbFjbOlUn6Vo4TnCA++ZT4UiopxUrl40o9Y4+GNCx70GO7428qqrwDElEVM0Ou9SWv2pjrw1kAA577p/3bpwtK9r+GSzil8HGSeeztrAVv2UsY/h5QBlDlgKA1MAYaAAyxsC3JQGOxEfXT9MTO3FKpmGViWnSJKBFOM1CKuXsTaAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvzP/2WN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f33; helo=mail-qv1-xf33.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvzP/2WN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::f33; helo=mail-qv1-xf33.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf33.google.com (mail-qv1-xf33.google.com [IPv6:2607:f8b0:4864:20::f33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjvlD5FfRz2xLG
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 08:05:43 +1100 (AEDT)
Received: by mail-qv1-xf33.google.com with SMTP id 6a1803df08f44-9215934a14cso42275056d6.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 13:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677541; x=1797282341; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=IvzP/2WNfI8MgXZCHekat9l5djMd92OqgbRMlagNApJSwD7taPGQk9An6TWkS1rqjY
         FrgN+usqGuiVskph9hCiSlpfg/prAhL6kRn+3udLM9fGY19mJntKmocZ+wUQpi/pc7bI
         LUQZiZBsSNF66ekvw8nMGsr5lw8G09WQhih2nCKA8zBLbxzhI4ZOxY2QVqWJxzy4U3uR
         9QVcCXFPSfenWLWKLHNDb8w4smbt2wSHPfJIX8c8nE3QSY/urRJ+GETLgwn3KT//5H7h
         Amhuw72b8Sl+oHyV9x+7aSBae1p2VJJEkNLsM1fMsXtlDrJZ6Aw6m2qVyhhdy4/9NIx7
         6naw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677541; x=1797282341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=vzMUavO8aIgw/JY0W01N1YvAW9ASA2ErL5OXr+CEdR9G5GaQg2lfYNNLUUeekRBlFf
         FhWdCJ1QRD1C0XwjmJY7iO+6/gSq7MNY+XxRPISHz9PksNjpIVvryEowf+VBUy58bSPN
         45JnKeE6IesvqoVFvk1fxm3tCNdxSWzSkE6I/elFpHg8K79nGPf1fPxfgH/V5FFCSg61
         9xJZOG2XsfAf8v5+8e5xdX+cphniatQ3aKq7FfYw9HN06tUmrFMZtFn4ZDfbMI6+YtOx
         b7z7rMONrAovUw20LlA1GajkjOWbumuuncKk23OHPs1WaRTFTAqwpJ8irkrG+crVAlZ4
         e77A==
X-Forwarded-Encrypted: i=1; AL+hErHn4khuV2Wr7whJ0x3r/z4/WGuuD0nJXFhjr28E2IaAkGLN2/6alfyP4vOYF8284OLRr5wxQAsi1jYKNIc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEIBgEn1kBEoZTwGnTVty6K4QmY2AeMa/n90Sb6/PLRKMPsP9Nk
	6an3g0qG/Ao4ibXdzaFHC4pehrggSLgbq38gp+1sHb2086UgceJNa3Wx
X-Gm-Gg: AZFdTZfdpGpQzoOIvtE6YwKE+d7vm92hpaidqlwlXVoPRh7zd3RxZTOr9lcfY8usNzI
	7AIf6bldFQgR39ciAdw7szOFLYo2rrBbu2bfTfleJUAuLRnzDGVQjGZaorolVUU5shEu3WusHUk
	RtX/Sz/h7mqphXDSrk2Xr/oaeCcRziBZBerdsmurQI5ZbhP9DIVWHluMjCtWp2mKTLrUZvvgexZ
	zqxilWOE76OgAooNqunhbb1mfvaa43vLEXBqAdsmVSrULW5WtaF0sulrc14YZkEkxtAFPXavF7+
	peVvi9ZBbrZidK0liQBwlzg5QBvW5f/2z8RsaWw+fE3mqiJpMGAAB9bJLy/nwLCAuOLtqlpKQCi
	GDNUvB4nCZA1u5RBircFZAtCWZXUtoyR1GHFsdeuI/ISWex+4W7Xlzv8wpYM7gEoDWeCbVhVENP
	piQQ6yQikJkx7iPfmLPDyhuElTilHRn5TVYcoPEYcc5KfDRsdkBUYB4T9EJDtyLSLnm6GVGMyT2
	twZ5U6/8O0shxfxnd5UZ/sYbJto6yy5c8u9mOvn1esafkOHNXWtAhtQ5x1pLsKp0QvwGeCF0Elg
	s/isamaOH6EUnZSW1e7sZCidmhVCff1lVNqy/mabGmwr/z0Ww5gZsJDMmFLwaFVXM0qa9ukJotE
	OA90Exgv4BHLM9pi1vmH3+4LM8fsp+ey0TOZ92w==
X-Received: by 2002:a0c:f08d:0:b0:921:efac:ba70 with SMTP id 6a1803df08f44-921efacd8a7mr122434796d6.25.1796677541047;
        Mon, 07 Dec 2026 13:05:41 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.05.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:05:40 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 1/3] llist: add __llist_add_ordered()
Date: Mon,  7 Dec 2026 13:05:32 -0800
Message-Id: <20261207210534.47295-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_ordered(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..129f38ee6acf 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+static inline void __llist_add_ordered(struct llist_node *new,
+				       struct llist_head *head)
+{
+	WRITE_ONCE(new->next, head->first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)


