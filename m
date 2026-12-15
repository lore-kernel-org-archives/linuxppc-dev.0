Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80693606A688
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 23:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTcu7t05
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpt151mBHz3c1C;
	Wed, 16 Dec 2026 10:04:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797375897;
	cv=none; b=LObQPE7bLQHbpixmHTrAuXD2kU3cbUBkICAhtSLboBAues54iaYZkhsVnjUbWYwcZWkYq3biVt/KtiAv+B0uva3RkKfMuXu1tqAT9lLOvKyvHs272rYlWwj0k3uBqVV1cpIcwMVrCYhBHx8J6i8N4aFlX30ljuO2bmrpP2+N/MdWA911S0q5Fixsu1t2DNRy6kQuSBg7p5OaA7OebBKITrRnucezE6L/8WetvHUUKU/o0JKt5nhlHLkgNIw/Kbz0hepQpOIgfZEkyKidCXFmqc7g3z2FgM5NwvFDX1ihYl+9UwdXgfdSuPo4tZzzut4t9X8G0QnsD0XbE5VpkVoDyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797375897; c=relaxed/relaxed;
	bh=X97WLcc9EMyNimNna8xzTlrLNlsm7Ml/OSYKrzi+Lnc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=H+0au8DYJi1odyGVFyUe9o3ZD4u4SJX0YBj45vUcDTq76l9XT3mX2xz/qq0ZALzqyPk1nceIjBgCA+Xu1iXQEDeSOeXBA/E8c9dWc9XEao4Sk7Jgo52PHpKwCBun6+g3UjH+nU/avrXsbhSQg5iHE9pPv36QK4XPZYDTvhN9vfS9NZNXbhy98owa249c1w0hqM2quL8zOeL844ikH9oD8QnVerZX9BB73O2seIiQ1PUxG8FeAH2UlgtWvzMzeIBZINAGnGhG/4wnLeOGy0X/0edh2v61Y6MSzXhNHVI9rHjd/7BRdYKPfGSto/rrVWQTFm0+zDsJjx+Akvwxz+Wi+w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTcu7t05; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTcu7t05;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpt140hzwz30DK
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 10:04:55 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8194843B23;
	Tue, 15 Dec 2026 23:04:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FEED1F01565;
	Tue, 15 Dec 2026 23:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375892;
	bh=X97WLcc9EMyNimNna8xzTlrLNlsm7Ml/OSYKrzi+Lnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oTcu7t05ToFISYwsb6+HvpX5DIyYed4vpyCIP+r4L8Dglj4WvOCRHEPVSszoT/L5H
	 l0BQELGk4R/TAPSiMeBs1nvKqEZtPytwOQKOW811n+9WdzXjvX3qr1FG6CvFAcqlN1
	 JZreEbRbm0+6VRwbNeXHBbsYxpvN74wUUCOYpT7jJ1h9sylCMQ53BnX7MUpUWx4ojZ
	 CW0xmyRU9oqs11YvDamoHAyMkFMJXpWO27djk6SAvdxdHDKPbgovPz0fjHjsgXsdgr
	 C0UEPmsjZlgOwOYWrJPr7nAHC2TH2Nl0e9h944Bwcf/m1M/MEqVaZmD3wHgwU4ntX6
	 d4/nUO/aLvyMg==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de,
	Arnd Bergmann <arnd@arndb.de>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	Andreas Schwab <schwab@linux-m68k.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-parisc@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Chris Zankel <chris@zankel.net>,
	Max Filippov <jcmvbkbc@gmail.com>
Subject: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
Date: Wed, 16 Dec 2026 00:04:41 +0100
Message-ID: <20261215230446.22864-2-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215230446.22864-1-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Every big endian architecture in the tree has an own copy of this struct and
stores the 64-bit value at the correct place, which is that the higher half is
stored first at the lower address.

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
 include/uapi/asm-generic/msgbuf.h | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..b79324a14c2e 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,8 @@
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
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -29,6 +24,16 @@ struct msqid64_ds {
 	long		 msg_stime;	/* last msgsnd time */
 	long		 msg_rtime;	/* last msgrcv time */
 	long		 msg_ctime;	/* last change time */
+#elif defined(__BIG_ENDIAN) || \
+      defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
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


