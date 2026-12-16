Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF7E606A327
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 22:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAfu7Hoa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqTmc50dNz30Vv;
	Thu, 17 Dec 2026 09:56:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797461776;
	cv=none; b=XGJukNzkTx0cXs7SUyQ+0JZ5UqgtWtzq8Y2kV9SLLZHpQOI+aHdjQMhmHtg40v/W1nwuJcnLuYkTDhbE7C6zz7c3hEE9lOOlSnZQVw4QgVRv8koZc6MEWGz/yoQSxvSvDFQkM6tzJYiBvZV1imPgxTkYB05Sr91lKDacUxXP39f0dwh+3YpfVL9Eu297qCTWAOPs9tKMNv7tFafrrY2n0ftyCQGoiaz6iaG4Whraaz9Uly4ga83CM7twARx64OA8RUSCZs1ypYGKSYbo052nCBwd9Rx6Mn0plyCG2AbjrZ9X3rNIIvUau1V9M/GFbgvUQ+HTHxNTaEn3zQZpB7eYKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797461776; c=relaxed/relaxed;
	bh=YwzEkeAVlHaO/urpdRH2R053NJ5WYx6Api+9VvlR88s=;
	h=Date:From:To:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Zntc0CbR2pXcvb3QlliixZ8zPM4qakgzKa0eZnA4auKNKfnuEsSpRZ7WukQZHpbh+yRT6P7aV9iz7UIkmvijbJLy0tZZwo99rt6x1rX7Ivez/cqAIbieaoPcQAQl48+Djk8q4ABYt+8Ukjf3F1NwPiCeuwhn4zFA9mkWTaW5QSZuFMi95KX7VRw3xPdliSTYucGfLfluS4TQmaFeScp6kxn2U84Ef7y5J8sNKtqo7oXiG7jlzs9EFydGaDe+U5e98XmkCjkQUfX/ycfBRJ87YyKomV3gl/6tiSYl2BNBIL0OyDnufSfZB4x++Jve0uwS8bo9FMWmvKYjs6U0AsCxdw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAfu7Hoa; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAfu7Hoa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqTmb5BkQz30Vb
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 09:56:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D679601EF;
	Wed, 16 Dec 2026 22:56:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768A51F00936;
	Wed, 16 Dec 2026 22:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461772;
	bh=YwzEkeAVlHaO/urpdRH2R053NJ5WYx6Api+9VvlR88s=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=VAfu7Hoa4mCFq2pKoFoLMXF1Mfc9wWfdm5vxV2/ibD8j6SaNJco2V6RZxnBXFMAeb
	 6eZX2/GMBtDzQvb/rfgKz50nHUjawUGK1hR98vIBIAxz2Un3hME3ewQVQi1Le2o4KF
	 HFDXQ6Mgen9ohQBJ9pQ2LW1/K5MSGdEFDvOlYMrT7S/r8VMHg1/osQoakcEwPW/LUU
	 rQCDoiQ6btEksrxM43zAAM5IElX9Mv5OhjZai2A3eH4Jt1BnNGDHVf6+ZForiadzJX
	 B0rLvGCMd2LwVyBnaksp4E3+UZbpqgcRbqjYBPnlLWI1qejD9GtPfz7hM8PetBGPGQ
	 469K1eIZBbgGA==
Date: Wed, 16 Dec 2026 23:56:08 +0100
From: Helge Deller <deller@kernel.org>
To: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
	Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Max Filippov <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	TAKANO Mitsuhiro <takano32@gmail.com>, linux-mips@vger.kernel.org,
	deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <ayMXCEfDBdeLuNxR@p100>
References: <20261216213059.23508-1-deller@kernel.org>
 <20261216213059.23508-2-deller@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216213059.23508-2-deller@kernel.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Here is a preliminary v3 version of this specific patch, which includes feedback
by sashiko-bot:

From: Helge Deller <deller@gmx.de>
Subject: [PATCH v3] uapi: Fix struct msqid64_ds for big-endian architectures

The comment for the msqid64_ds states that:
"On big-endian systems, the lower half [of the 64-bit time entries] is
in the wrong place."

This is wrong for some big-endian architectures which have an own copy of this
struct and store the 64-bit value at the correct place in high/low layout.

Drop this statement and add an implementation for 32-bit big-endian targets,
so that upcoming patches can drop the architecture-specific headers and switch
to this generic header instead.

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

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..87664cc3e909 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,16 @@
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
+ * Note that
+ * - powerpc uses the high/low layout for both big-endian and little-endian
+ *   userland
+ * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
+ *   __BITS_PER_LONG == 32
+ * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
+ *   sh-be, and arc-be use the low/high layout
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -25,10 +28,19 @@
 
 struct msqid64_ds {
 	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
+#if (__BITS_PER_LONG == 64) || defined(__mips64)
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

