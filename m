Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F22606A683
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6/phZZS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqRtQ5W3sz3fKp;
	Thu, 17 Dec 2026 08:31:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797456670;
	cv=none; b=KrXQA7ff8K583Nv0jwE++ioVr4XHONOu1T9Rd8pkEXySREd84kgo5v30JJ9y6IuwtTyM1fF5GcpMovgUg++pzJavOKNu36z4hFp39Y5A6ovabMB9ai6rwU4AN+6mhf6PHLUR28YYokj50taDW6EmlPzEzuM0yvQjEZRTmPyoKzk3Df0/6Zk4xjv5NcDNU/RL6nNdr7rOF/zpjTfYbEUNP3a5htBlS3BjEmnymAId6LOoxD21usSxubp81T5KcaP92puwO1AlnW/45Mt6pgXugj1sRF0+J7YBv8zUHunzBm7Qgw0cbC4v28IHg6NYnU5QTAhkBBnLbeZP9twx6B0wQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797456670; c=relaxed/relaxed;
	bh=/4uWGqxCyHCf9CjlroudUz88YYu5ipAPoUOu/ajgi9k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mV2jn9suJzcVuo1/biKJtmxlCqp+2HPH1YWLLFoaOMzHUD6JxVVkGd2eOtB0lowtcSsA8yl7A6QcbETiZmcbr/GLxnH9KpmBD3nBPrqAgpcp0rkUfEMFvyI8crCQZnNl2Ps4BcEewzp/RJybUnLGDryL27KiYWvdOrW98IgjAg8Sa5hd5oqxiZ8omr0Dzcp4FOAJOUODyz4gRNMrmXn7J/G6hi+DFa4jB6xygsczTosyCNwaNL5N9BaTOVv1er4gXlpbguSYmRVKPo/AWj0tbucdTvF9YmMwIyQ2+XDaAVOerzxB8x+GRDBT3k5kSWVHsevBDIqo+45agIUZKcWc6w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6/phZZS; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6/phZZS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqRtP6S9tz3cdT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 08:31:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CB8745CF8;
	Wed, 16 Dec 2026 21:31:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1CE21F00936;
	Wed, 16 Dec 2026 21:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456667;
	bh=/4uWGqxCyHCf9CjlroudUz88YYu5ipAPoUOu/ajgi9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T6/phZZSQ+0quXL5pHsECozAyzum3FDG0ZtbdqmivrcZ10fhw0wBKeK70C8/Fjxwh
	 RN2U3zCv6FHm9iUYinJYTqn7RSzLeEYFOd6NHGd5hrGAkTgEFtMBjy+aBoPW4nRlyl
	 i1OsfJqnip2cIXqCeHE8shuu5A6+LNcmn+/xX1bWnc5CavC659wkAxRlW50+OvhEr/
	 5Ek+Ooi7usOAxHugLCWt/R6oIbZmTYiDSgh7ngI+/rIUwxmgfffnA7Kanf5IG97mIB
	 AjOTHMLdQFjc9WHz4ugE20u8FyOpfNDjokXvy2YrUwn1P5hOYm6QVOaKp13Sgcx8cT
	 St9/pUjffn88Q==
From: Helge Deller <deller@kernel.org>
To: sparclinux@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Chris Zankel <chris@zankel.net>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Max Filippov <jcmvbkbc@gmail.com>,
	linux-parisc@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	linux-mips@vger.kernel.org
Cc: deller@gmx.de
Subject: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
Date: Wed, 16 Dec 2026 22:30:54 +0100
Message-ID: <20261216213059.23508-2-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216213059.23508-1-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The comment for the msqid64_ds states that:
"On big-endian systems, the lower half [the 64-bit time entries] is
in the wrong place."

This is wrong and does not reflect the reality.
Most big endian architectures in the tree have an own copy of this struct and
store the 64-bit value at the correct place (high/low layout).

Drop this wrong statement.
In addition, add the implementation for 32-bit big-endian targets, so that
upcoming patches can drop the architecture-specific headers and switch to this
generic header instead.

Note that this patch does not affect 64-bit architectures since they continue
to use the 64-bit "long" entries.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Andreas Schwab <schwab@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-mips@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-parisc@vger.kernel.org
Cc: sparclinux@vger.kernel.org
Cc: Chris Zankel <chris@zankel.net>
Cc: Max Filippov <jcmvbkbc@gmail.com>
---
 include/uapi/asm-generic/msgbuf.h | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..8d496ba5423e 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,11 @@
  * Note extra padding because this structure is passed back and forth
  * between kernel and user space.
  *
- * msqid64_ds was originally meant to be architecture specific, but
- * everyone just ended up making identical copies without specific
- * optimizations, so we may just as well all use the same one.
- *
  * 64 bit architectures use a 64-bit long time field here, while
  * 32 bit architectures have a pair of unsigned long values.
- * On big-endian systems, the lower half is in the wrong place.
+ *
+ * Note that powerpc uses the high/low layout for both big-endian
+ * and little-endian userland.
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -29,6 +27,15 @@ struct msqid64_ds {
 	long		 msg_stime;	/* last msgsnd time */
 	long		 msg_rtime;	/* last msgrcv time */
 	long		 msg_ctime;	/* last change time */
+#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
+      defined(__PPC__)      || defined(__powerpc__)	|| \
+      defined(__sparc__)    || defined(__hppa__)
+	unsigned long	msg_stime_high; /* last msgsnd time */
+	unsigned long	msg_stime;
+	unsigned long	msg_rtime_high; /* last msgrcv time */
+	unsigned long	msg_rtime;
+	unsigned long	msg_ctime_high; /* last change time */
+	unsigned long	msg_ctime;
 #else
 	unsigned long	msg_stime;	/* last msgsnd time */
 	unsigned long	msg_stime_high;
-- 
2.54.0


