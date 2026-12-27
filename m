Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6638A606A320
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 15:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbYZ9R6H
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jy39p11RDz2xqt;
	Mon, 28 Dec 2026 02:22:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798384942;
	cv=none; b=Mx2Y5TqwpKlOSkO56IHXRPDaic7vH6hVH6abGQnofij3XZrAtN3uagAIDuO0/QQQKB3tvoHX29V+R/UCHXA8fNHfljG8H298plGgPUKJwUL/zwCjY85xv447AqZRA0JoL4RbjWqd6dUsx9fdwI9aJqSUxVRYyTI20b2oUblbPRG7cWo0k57X34kxR6KlFN9sQ7xFz/I/MI2YESzwtlL8eY0aPfN1sx3G4GqDHJ9pIhmjxCn35UgA/mG0CDwAiN0Omr6T22V0l/end8vMsbu1JHDqcwsF+ZofzGxydhRZ0l/dR/byGrUCK0RdgEgS3RZwbIiZDhlq3WekqqAN+vqvCA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798384942; c=relaxed/relaxed;
	bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=IGnYK3GsP55UeoDxfPRLuVcnDZDPR/vcPGex2dCa+2E1mXqsHy1zN4ovQpEaVcJaaA/02zkECSs3EBtMM46Linpklff0b/C5YMyjbIlOaeRCzrRB1s0ZwGO8KWWNkNSW+fuZSz9Rpkz5zpIi63nTDkNM52Jw9XRr3m42LcC7Nf2OGCdXCwDLsZMMoGuUizdDQCfEHZSugFgOH+jCUY/WVzuWtzKs8neRVPS3LCVJiYGIwnqHLVkEmwWtlxONKg2sStnwEl4SvsULFTat1EEO+/CqoIOjo6+LCM/iw3ExMFqXCBOM/NIaI1tR2P8Sktv2Fb9KsH5tdRD8VU+v+F0NRQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbYZ9R6H; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbYZ9R6H;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com [IPv6:2a00:1450:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy39m4J9Vz2xnQ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 02:22:20 +1100 (AEDT)
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2715380f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 07:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384937; x=1798989737; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
        b=UbYZ9R6H69G/sxXTbnktMZIl1jBBDQrxfpIljOPTEVeMycg7Hjmbju6RmSGgIntvXS
         /VpgyFXJ34zzYg3yy3LKkCwCAjWVV59SYJfZVTKcDQNbrjQZDp2NQwwQCgeV7UnM3f+g
         lOq2XWRAbzV0f4DvM5y+pwy6fEa1rWRDIxXJtJGRaSKE//mvW8rtNlHQxbBWsW5Q4GeY
         V2Win6S5aL0f2UkrygF8zsiZeIN+ZaDphMsKHxUnpPK5cIRXoq+Ep+4V0tMP23kRQgYt
         mDOZaTeADWTnXRpz1wa8J3AXxT/v3rZmCenQXKkO9rWYohdFW7ajZsD+ZQOVQPAdJnc7
         ME7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384937; x=1798989737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
        b=ChopVsNhBWVd19NtQJjeRpZx8UmKcV7+SgBs6UJ5EtoddKrCGkPTq6N58xSUbKB1kF
         7B/tivqS3C6RZ+KUkvrdiKKHbYLDc+h4yeKdz1Xm9XJ4AviSqk4v42RxHeAX4RHdj129
         ZI23B2dkjxVkbYi0544WmmBSU1SsWuUThpPRjv2Vy4utxzRhL18goqUlOCHNasFcWrnZ
         vBXw/iKM4kIbSssAh/ooVen+huWmFAf3YUJElET0oT72aAYCk5J41hwQgMzZincBZYra
         Yr1BtrWjMtDWq31gMpJ+0g/9un/7ECdkS+TnMyRxlopkbl6TPc8i0XGQ5WOgyUe/4Lgv
         BBhQ==
X-Forwarded-Encrypted: i=1; AL+hErHAoZH9S1SkrHOOuQLHzoJ9KpLSwSNe6oJrMFnRMw9DU1M/rWgdqjdcdAtOZ3gnCn4io9jtTWJ0GS+RGHE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHY5HVK29dvh5dDZIxehQc48G1XFxVpzf6K1L8jS9sCOcweyj2l
	JjBSG+pUplCWe9zHo10uVRrUnlRZocgUXYRXAwM2tEOeltQBCHzBsFEC
X-Gm-Gg: AZFdTZeP3Y/6FsYLZehZD2jJGofu7O+7ZLqUZqweWkJ3YNJGEQYeainrFfuAGrD6PmF
	Vb/U+JJn9o16yuZYqmCtHRdoradsxkSq0bEH4+DGuzMTRGyvTCIOTzcaD/P+5H/YiGCv1PeAqpa
	1sH+1SqgcMOz4a8BfzwbFLbisHHgZKO0ei75YC+c+fYGWhPqOkiq5snuilmAUf/t4ah/0U83bG/
	anwg7W/c/PdfrbDURhYU4SFZ6pDi4x3h8kg2lZm+f9TQzwp/fkwzxwLmTh2Zrp+vRViEu3v2U3T
	jEKGMLk4PnoyGTD8yY4aHLPqjnya+vIInRAZGsn1FR1M5GtmZsqrjq6W+LxdXEBWWma5hJ8NbEx
	gp5yMadcLY91MHToKlBW+hstOZHlFI2ggiQ0rk9ImOkiA58QFF6XRatuXyrh8zprSDtYKRIz50b
	zUgwE31bvoqvW38L9J09b679LyO3pzbqfm/SmNj1mGe8YPReEp/jO91BXE7GYhP57lA71+leTJf
	QLdphMtrTm/pFaZbUl/Oh6PDZjxXuC8jYx4/N71yJ4MtPM65rQV84DPgYd9u6HGZ8HPBoG9x2Oe
	C7MFk6uIucxrhvzEqGaKzyg+WOpynQ20Z/4QBjhUBO2o8K7pHOOo1EgyIstFRYkkFvjOhLo+jEU
	THWtXOz6RgByqKdyjGsEXKX0KlmyenwyAkHB+TZ4XxyTzBZUJ2CHB3UGS76Bs+xqnX8KFqU2ha5
	UbiQaeTPmn9yWHa0cXsRulM9GZIi8lGzla1cOeIO6bn9DuOcM47NBU5cO9pwUuINdDude/zUrtF
	w==
X-Received: by 2002:a05:6000:1789:b0:4f1:377f:70a0 with SMTP id ffacd0b85a97d-4f1377f71f4mr28385682f8f.30.1798384936836;
        Sun, 27 Dec 2026 07:22:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm13126879f8f.4.2026.12.27.07.22.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/e6500: Do not release the TLB lock without holding it
Date: Sun, 27 Dec 2026 16:22:14 +0100
Message-ID: <20261227152214.24173-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The two threads of a core share a lock for changes in TLB1. When the
kernel touches an address that is not in the vmalloc area and has no
mapping, the TLB miss handler gives up before it takes that lock, but
the code at tlb_miss_fault_e6500 releases it anyway. If the other thread
holds it at that moment, both can write to TLB1 at the same time.

Set cr1.eq so that tlb_unlock_e6500 leaves the lock alone.

Fixes: 28efc35fe68d ("powerpc/e6500: TLB miss handler with hardware tablewalk support")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Found by reading the code. In QEMU, I set the lock by hand as if the
other thread had taken it, and the handler cleared it. With the patch,
it stays set. I did not test two threads at the same time, because I do
not have the hardware. The patch does not depend on my KUAP series.

 arch/powerpc/mm/nohash/tlb_low_64e.S | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/nohash/tlb_low_64e.S b/arch/powerpc/mm/nohash/tlb_low_64e.S
index de568297d..58e3bfc33 100644
--- a/arch/powerpc/mm/nohash/tlb_low_64e.S
+++ b/arch/powerpc/mm/nohash/tlb_low_64e.S
@@ -436,7 +436,7 @@ tlb_miss_huge_done_e6500:
 tlb_miss_done_e6500:
 	.macro	tlb_unlock_e6500
 BEGIN_FTR_SECTION
-	beq	cr1,1f		/* no unlock if lock was recursively grabbed */
+	beq	cr1,1f		/* no unlock if lock was not taken here */
 	li	r15,0
 	isync
 	stb	r15,0(r11)
@@ -493,6 +493,7 @@ tlb_miss_kernel_e6500:
 	xoris	r15,r15,0xc		/* Check for vmalloc region */
 	cmplwi	cr1,r15,1
 	beq+	cr1,tlb_miss_common_e6500
+	crset	cr1*4+eq		/* lock not taken, no unlock */
 
 tlb_miss_fault_e6500:
 	tlb_unlock_e6500

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


