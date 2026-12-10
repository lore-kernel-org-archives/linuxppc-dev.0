Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C8F606A329
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPm0YJO5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ2S3X14z30VX;
	Fri, 11 Dec 2026 00:54:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910880;
	cv=none; b=eCWbOTNH6DVtsV01DUrhPMpt8EaSUp3ydabtHj8QLQyqO4upTZSxHVo2UUHD31l78BeZuuK+RG1NadDtp0qf6/9ZvgUVYU8p0WZ9R7lBoSQjo6/igIUtnZOooE2Ym3ixHEzRTZ6qzassTYdseT7EUTxRTra0AHUzuIt3eh1SDJ6ZqopqyduhO7PWLFczYjWaDT77vKeyAo3hMpUCz6TL8iBXqaMN2Y7VFJ0ddyrsqgBOIApi10PJ9A1CHiIEYnUbcobNzsxNJykRu18TgxTS1Ma16qyh2ZiMES9NhaRPnI3142C7xekKDBNVt7R9Ual1Y0MWzeAAg4dEcPh4+Ji+mg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910880; c=relaxed/relaxed;
	bh=i6dfOi2PLe8Jy6Wha4V6fGSLgxa/TpdpaNeJpTkEN/c=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=QtgDywUJHoTm3VKsNWv738dXylxPG8/bj8aGnVq16GZ89dhWuk3jB7kUYUHdSI76u9EB2KEziDGSi7Txb7zbtJOn3f7BR64o8WWKk/p/U4UyZTehgeFlZ3LAzUJBX4i4tm1JGdVF5QjbZ53C3av8E/K+CgNrLHeUSnuvAW1hXlf/6/JtWJNLhz0mMY6E5rrEf01zvq1kuDt/OrnuBYx6JyHZENQM9d/6Jre4ltWSpjBcGTPbz3GKhz2tyHlEbj6kNW13Ys42ufGVgeTK681Ted+zw/gilxwYpHP7Q9MCAPnz+ELULgU3vi+/j8d5hqmFkzrMdA5X69U95k5q+gTEyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPm0YJO5; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=julianbraha@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPm0YJO5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=julianbraha@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ2Q67mrz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:54:38 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso444893f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 05:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910874; x=1797515674; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6dfOi2PLe8Jy6Wha4V6fGSLgxa/TpdpaNeJpTkEN/c=;
        b=hPm0YJO5x7VtwQyxspUWVT4VOWhd7yVc8d6PhAlb8eQGt0ff5S/Oc+O4OHxBmu3/DJ
         dSRQX+yiOeYdk3zkgTBTFAiZXNlXcc3+GqgyIzHQJbNInZHL+8p2yKgbDl3WwUcZHocL
         mk9RrtqR2dxaPQnwWSYLoH8h+X60aUtLxFnMxtcB2GObGGvrhpFg2C4eK5Vz0GJJyRyx
         wF0+zKRI2z7fvRqcFwNgAyuMfVPp4m/yirUjl6Gw+zbG6qUrpRBzG7U+yVu3H9ruuouH
         aZ6oBCY3URkI1FgvpnoIKitkS4N2CBYX6wfK7RCK+Wpkv4sy0VQ1ko1Qomip+UeGAM7R
         /T7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910874; x=1797515674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6dfOi2PLe8Jy6Wha4V6fGSLgxa/TpdpaNeJpTkEN/c=;
        b=NJ0IbFcY9NdH4P1ZqNR/+yWyfY6hquffpl32Ess3BLusDYFG56kZgmdzV/CwlinQk+
         yIGFaOLEKN2x7tY92cEcBTFOtgovVAvk8amyhNjMG1u6OSmuWKDGH4OKIece/a1Wp2aU
         HCGn4nJwo3u8ZnSJ2gsakfgQZTIEQzO5rl1R1odoQrsCSmSE02nIHBXWHj0bz6SsNwdK
         GHJ9pCFel8x3cXLhgKdKZnFM9VGMR33DL9xel1kB6zjpwgyOqi3358cplgqoaetqhbwK
         5ReZoePSKd5ffEieQzmR5QtfWCu4I4pJcRjqyowKcd9XYcpp+Q9EJz+ytdQA+WmDkaUo
         8AnA==
X-Forwarded-Encrypted: i=1; AL+hErFS6SFhbOjyigFt5Zv/OIe3ISnL5JZl9rJjfuFiPYpruVbPUBuoE+MW5mMzH/ZKu3aJn/iqDn3VmFr19gk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEl6JeaSMVg0f3vlJxgXUReXqzhXJv+U18NIvMAmcHB6yRTOVi9
	vRACU8UePjefHvTTaLKEmz/GM+CsaDMvkuuRtcvOlESrvu5X3YFhUrJb
X-Gm-Gg: AZFdTZcUJB8aDZrai/bSGZ1dwD/5hMl9rMec4DiXupsjosf0Ti9gH1NOtD6WtbWURXL
	LGxVeGNhF8w36YKZFRP/ZoAKgjbgPs/KajUzBzYZbz+7XJPAOILlTFi1f5MDtR2pCO8Zw3NTxcq
	doGKlD3HMmxva8eZ81yywMQ/iq18L+ZQez0oHFCHtcBotfpe1HVtKwF1NHGfCLVQXb2DnHJNdtj
	bc2ulJ77wfUpllfPd4/jLfqxvhUXX/PE1fJsy2awnOcBNBgSatRTcv4z1Wi8JCck6sECjCy630I
	nGCf/CREv1SifdZ3628cE7LkJYWmFXYaS41fJoF0nKoKeZcgiDAkU7vLLvqhd7aytWgBSwbudAk
	iLtodiwQLQWCa+J3hHcHcBNK4pxPggMEkuET4VrOPvLkT+tj30AW9zBSoasoXRy9+7yFSS0pV8S
	/V5ItzqLS8ae7fZNtN7z42wgt+xLB54Xm2hLAB59o0+/Z9Qtys6mxOANVxvid37dhGVNb98rB9K
	BEBCKw5sJfdbrhTJWzZ5Pe2xQl7BmmqA7xLEf/GcxxEgs0B0S1x9nDPJw6xq7yLy0HDs7bSU3G7
	cO6QfBlPSbFBdf8cKPKRL0ZZPHthBwF63KpLvywulz/4QFttRyH9pKAO1UTa/4H4/fIIaoO6tpb
	spvSwEFAjD3lNvro=
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr11135593f8f.22.1796910873818;
        Thu, 10 Dec 2026 05:54:33 -0800 (PST)
Received: from nixos-office (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5af2sm10690925f8f.18.2026.12.10.05.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:54:33 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] powerpc/math-emu: cleanup dead udivmodti4.c
Date: Thu, 10 Dec 2026 13:54:29 +0000
Message-ID: <20261210135429.575497-1-julianbraha@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

udivmodti4.c has been dead code since:
commit d2b194ed8208 ("powerpc/math-emu: Use kernel generic math-emu code")

That commit removed the only caller of _fp_udivmodti4(), which was in
arch/powerpc/math-emu/op-2.h.

Without any Makefile or includes for this file, it is completely dead.
Let's remove it.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/powerpc/math-emu/udivmodti4.c | 192 -----------------------------
 1 file changed, 192 deletions(-)
 delete mode 100644 arch/powerpc/math-emu/udivmodti4.c

diff --git a/arch/powerpc/math-emu/udivmodti4.c b/arch/powerpc/math-emu/udivmodti4.c
deleted file mode 100644
index 1e52633dcbb7..000000000000
--- a/arch/powerpc/math-emu/udivmodti4.c
+++ /dev/null
@@ -1,192 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/* This has so very few changes over libgcc2's __udivmoddi4 it isn't funny.  */
-
-#include <math-emu/soft-fp.h>
-
-#undef count_leading_zeros
-#define count_leading_zeros  __FP_CLZ
-
-void
-_fp_udivmodti4(_FP_W_TYPE q[2], _FP_W_TYPE r[2],
-	       _FP_W_TYPE n1, _FP_W_TYPE n0,
-	       _FP_W_TYPE d1, _FP_W_TYPE d0)
-{
-  _FP_W_TYPE q0, q1, r0, r1;
-  _FP_I_TYPE b, bm;
-
-  if (d1 == 0)
-    {
-#if !UDIV_NEEDS_NORMALIZATION
-      if (d0 > n1)
-	{
-	  /* 0q = nn / 0D */
-
-	  udiv_qrnnd (q0, n0, n1, n0, d0);
-	  q1 = 0;
-
-	  /* Remainder in n0.  */
-	}
-      else
-	{
-	  /* qq = NN / 0d */
-
-	  if (d0 == 0)
-	    d0 = 1 / d0;	/* Divide intentionally by zero.  */
-
-	  udiv_qrnnd (q1, n1, 0, n1, d0);
-	  udiv_qrnnd (q0, n0, n1, n0, d0);
-
-	  /* Remainder in n0.  */
-	}
-
-      r0 = n0;
-      r1 = 0;
-
-#else /* UDIV_NEEDS_NORMALIZATION */
-
-      if (d0 > n1)
-	{
-	  /* 0q = nn / 0D */
-
-	  count_leading_zeros (bm, d0);
-
-	  if (bm != 0)
-	    {
-	      /* Normalize, i.e. make the most significant bit of the
-		 denominator set.  */
-
-	      d0 = d0 << bm;
-	      n1 = (n1 << bm) | (n0 >> (_FP_W_TYPE_SIZE - bm));
-	      n0 = n0 << bm;
-	    }
-
-	  udiv_qrnnd (q0, n0, n1, n0, d0);
-	  q1 = 0;
-
-	  /* Remainder in n0 >> bm.  */
-	}
-      else
-	{
-	  /* qq = NN / 0d */
-
-	  if (d0 == 0)
-	    d0 = 1 / d0;	/* Divide intentionally by zero.  */
-
-	  count_leading_zeros (bm, d0);
-
-	  if (bm == 0)
-	    {
-	      /* From (n1 >= d0) /\ (the most significant bit of d0 is set),
-		 conclude (the most significant bit of n1 is set) /\ (the
-		 leading quotient digit q1 = 1).
-
-		 This special case is necessary, not an optimization.
-		 (Shifts counts of SI_TYPE_SIZE are undefined.)  */
-
-	      n1 -= d0;
-	      q1 = 1;
-	    }
-	  else
-	    {
-	      _FP_W_TYPE n2;
-
-	      /* Normalize.  */
-
-	      b = _FP_W_TYPE_SIZE - bm;
-
-	      d0 = d0 << bm;
-	      n2 = n1 >> b;
-	      n1 = (n1 << bm) | (n0 >> b);
-	      n0 = n0 << bm;
-
-	      udiv_qrnnd (q1, n1, n2, n1, d0);
-	    }
-
-	  /* n1 != d0...  */
-
-	  udiv_qrnnd (q0, n0, n1, n0, d0);
-
-	  /* Remainder in n0 >> bm.  */
-	}
-
-      r0 = n0 >> bm;
-      r1 = 0;
-#endif /* UDIV_NEEDS_NORMALIZATION */
-    }
-  else
-    {
-      if (d1 > n1)
-	{
-	  /* 00 = nn / DD */
-
-	  q0 = 0;
-	  q1 = 0;
-
-	  /* Remainder in n1n0.  */
-	  r0 = n0;
-	  r1 = n1;
-	}
-      else
-	{
-	  /* 0q = NN / dd */
-
-	  count_leading_zeros (bm, d1);
-	  if (bm == 0)
-	    {
-	      /* From (n1 >= d1) /\ (the most significant bit of d1 is set),
-		 conclude (the most significant bit of n1 is set) /\ (the
-		 quotient digit q0 = 0 or 1).
-
-		 This special case is necessary, not an optimization.  */
-
-	      /* The condition on the next line takes advantage of that
-		 n1 >= d1 (true due to program flow).  */
-	      if (n1 > d1 || n0 >= d0)
-		{
-		  q0 = 1;
-		  sub_ddmmss (n1, n0, n1, n0, d1, d0);
-		}
-	      else
-		q0 = 0;
-
-	      q1 = 0;
-
-	      r0 = n0;
-	      r1 = n1;
-	    }
-	  else
-	    {
-	      _FP_W_TYPE m1, m0, n2;
-
-	      /* Normalize.  */
-
-	      b = _FP_W_TYPE_SIZE - bm;
-
-	      d1 = (d1 << bm) | (d0 >> b);
-	      d0 = d0 << bm;
-	      n2 = n1 >> b;
-	      n1 = (n1 << bm) | (n0 >> b);
-	      n0 = n0 << bm;
-
-	      udiv_qrnnd (q0, n1, n2, n1, d1);
-	      umul_ppmm (m1, m0, q0, d0);
-
-	      if (m1 > n1 || (m1 == n1 && m0 > n0))
-		{
-		  q0--;
-		  sub_ddmmss (m1, m0, m1, m0, d1, d0);
-		}
-
-	      q1 = 0;
-
-	      /* Remainder in (n1n0 - m1m0) >> bm.  */
-	      sub_ddmmss (n1, n0, n1, n0, m1, m0);
-	      r0 = (n1 << b) | (n0 >> bm);
-	      r1 = n1 >> bm;
-	    }
-	}
-    }
-
-  q[0] = q0; q[1] = q1;
-  r[0] = r0, r[1] = r1;
-}
-- 
2.56.1


