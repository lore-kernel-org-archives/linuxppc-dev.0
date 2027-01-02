Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2634F606A683
	for <linuxppc-dev@archiver.kernel.org>; Sat,  2 Jan 2027 07:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Ba5oLouL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k1XXZ15VLz2yCP;
	Sat, 02 Jan 2027 18:35:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798875342;
	cv=none; b=MeNFy76aE7T9l6jT3XyYNAA5GbtZHRCkMZZET8p5i4Rg/j7ET9n7IGmI+wsFEM5Zg/cioOovbxNI67zzK1VESB0q3UwM24Jc8wUO8INWEWelDYyKHNz+R9oJDleh1VnoPiGFIr4fgB+Hfz+sdiOkoGRixdIkd07pC0qz/jPcdfb5mKzozTPRRPrlHCi/oOc2nNaLVaS0kMZs2Q8lZa+UGqImOYr2SVSKGsohsOXU/A5pcNDs7c38yniYrlt5BNYH8BapRCow9WRJDdjxuS+2M5daxwtOand4lrVPGlDqS5DUGRncgPPRNNgW4fHjokQ+ndNFnlRg6dW36VnTthMrfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798875342; c=relaxed/relaxed;
	bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=e16UEyIvcg+ZPTR4F48kyvgrZ2YXHK4uS9/zdlx4gl5zuYdlQUVjohMR6QRIvC0TAji1QWWAGndAQfYmTe7QND1UrUyKr8U4eM4WumiX9s7SnUaeSaRxoOinyPRZ1XcQIyjh9SVTzSvk8bHaukTbj+m5ZdwG9W+HWH0OHvVcAtwK7TD1DUd1mObClLbKN/oX+53Mq/LaXO51gnExe+R7H3/YURWY2yRJ2/MBTc90MANjAXrzEwR2wYYRyE0gOYihVlR8UNe/o7XP/mKowgsOByjzgcYEvOxTqQ8SegQkzr793uYZM+nkyw1CKnEPjl085k3gx/rsMgyrlGeJ2ZUczw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Ba5oLouL; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Ba5oLouL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com [IPv6:2607:f8b0:4864:20::1336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k1XXX5tyjz2y8p
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 18:35:40 +1100 (AEDT)
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-33fb4680717so423852eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 23:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875338; x=1799480138; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
        b=Ba5oLouLWtG/008DvnedHmeELlaJQj5mQ/tTuBqdpkxgzeGt0/wZ3y6B8AUlNLeJ27
         Z5aZfnc+dt8pVIJtTppeLWBA2JXzelVLjzbQduOxMOKM7x7ujZZlG2FmRgJ5fsadTfd8
         dHaoOpg5lUguAAxA60r7jWq6qFdDwsu9b0tL3u2YIGqSw+wkqeIAYQweBp+P6R47xzKO
         /0F6G/YoIj4UK1Q9sDgxI0PMTzSYecbpzhHWHZYKCq3g2j68CbqarAyJM2QNfBvyQozy
         oyn8YkosKbDyKh+SfqgopypqZxOpf15ycD9e4Nem/OG4i8sdLCXrtGu682tZoXSO2XhH
         w76w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875338; x=1799480138;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
        b=bsq3zWzY+5VltiUmcq+o3nJykYAbqfiQEvV5JEY9h4aCapnipY5tIai5FU4crOzyXy
         YGuMH3X5TsCHrwDfoWD/78XNYOo34GBdME2tTnCsexQgEgynCkPRTbsHs2kaiuEYl1aO
         oedxB7Gb0gnlTnfz/Km/V/j8vjk/hyldXoD6A7On4x07K5YSka4guTzFUZ7g5YgwiUMy
         b7RvyGyThH9oMI7wDXzEHV6lkSqCCxcX/cQ2w2OtMEeDa7K66DSZ9iBdoQh4wzy/FtXR
         gCNiHXt8eBeTEOBpv3pzK7oiR4WWoiYi7lTTz2EIF8kAtYI+p2BUJul/3d50+V9n13sG
         S06w==
X-Gm-Message-State: AB4q+uHvSu8KB3ZqmjQrST9SOfv0oRZy/xqQbnRpcv3dbyG8aU+WSEPC
	rUvB0ESnKi2OxQzh7S+mEGdz3Q9+1cft+tkrSGd0cSuefTkYLW8TRT+1yEU9XUnptDYWmqUFYiM
	sIs1VbJ3egA==
X-Gm-Gg: AZFdTZeuwfT0MTUVBHJjimO4LeMRXGTrTBDbeUVu9oLqeA3gPNZA4EnGaq/Fe/iSCGH
	Ej6H69Lu8y102fkctEYUE6NZVOcXuJAqUhB2vTvxSbM5uqO+1Gm/zwlOjk0CcRqbD08kBl4Yc0p
	0yR0wTtRyIvT4qrYmcJxngilkGBFD/uEFopxfuwQQ7cU96r5tWTyBLJFRa6RdD6bvhNFg9rC5DW
	F1NMBGytWhJNApzW4H0HX8MfIxCFu2fPzeDrAJSr63MECDZlv4EXY9doe6xcQauYrT1o0LAefuc
	U/P1V+u9r35zoxogj1ICkVdZh0uM+NH9vxrrgEiHIaQiR5/WqapWVGeTD5zbr4smzc7pI9guj8c
	9XZm38vZhpViwJfeaawHg7D9vci6MGK6439Rm2X7v5AMoRh1fZ9cpxRoyIhViQk7UCBDXrdIyGr
	6LLV9QWbqk4f6vGqMSFRYh4FGpW+oLOYJGvkTBkc2Cs4TsYQXpLgaqiCn28CnED2eVZjLu65y6u
	W/MJmXCVeqr1/rt8pbBe+dkeOlM6lHq1pxZYTaP9nKJhCXH4ZUqvTjxZmyUt0QpbWXEscS5hanM
	yZAj0CCEbh0CyYKESBYwpn3H0rFNOXPbwYe3vocrtHr0upiTuuZJq1J1tjN7kBXTRE5Q/S5srgH
	BmXOmHdU8hmWCO6U97VTjgmTPaDbF9PgScFPdU5OYW1138tfH2PGDW+5hf32KRPSoUjwIEWDM5h
	Pkv/N8+0PmjRap+m/V
X-Received: by 2002:a05:7300:3b1a:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38d7240d562mr18586503eec.3.1798875337842;
        Fri, 01 Jan 2027 23:35:37 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:37 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] powerpc/64s: No KFENCE reports from creating a hibernation image
Date: Sat,  2 Jan 2027 18:35:24 +1100
Message-ID: <20270102073526.32191-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With KFENCE enabled, creating a hibernation image on 64-bit Book3S gives
a KFENCE report for every protected page of the pool: about 290 for one
image in QEMU, and 488 on a POWER9 machine. The snapshot asks
kernel_page_present() before it reads a page, and on powerpc that is a
stub which says yes.

Patch 1 lets an architecture provide kernel_page_present() without
selecting ARCH_HAS_SET_DIRECT_MAP, which brings in more than the answer
to that question. It touches include/linux/set_memory.h and a comment
in kernel/power/snapshot.c, and changes nothing for an architecture
that does not use it.

Patch 2 provides the function on 64-bit Book3S, from the kernel page
table under radix and from the slot array that KFENCE keeps under hash.

An earlier version of this that I had prepared, and not posted, selected
ARCH_HAS_SET_DIRECT_MAP for powerpc instead. This is the smaller change.
If the hook in patch 1 is not wanted, the message of patch 2 names the
alternative I can see.

It is on powerpc/next at 18aa406c518c and applies without anything
else. The tests were made on top of

  [PATCH 0/6] powerpc/swsusp: Resume from hibernation in a radix pseries guest
  20261222230445.35663-1-8@tle.id.au

and of PowerNV hibernation patches that are not posted yet, because
that is where I can hibernate a machine. The message of patch 2 has the
numbers.

Trung Lê (2):
  mm: Let an architecture provide kernel_page_present() on its own
  powerpc/64s: Tell the hibernation snapshot which pages KFENCE has
    unmapped

 arch/powerpc/include/asm/set_memory.h |  9 +++++++++
 arch/powerpc/mm/book3s64/hash_utils.c | 24 ++++++++++++++++++++++++
 arch/powerpc/mm/mmu_decl.h            |  1 +
 arch/powerpc/mm/pageattr.c            | 20 ++++++++++++++++++++
 include/linux/set_memory.h            |  9 +++++++++
 kernel/power/snapshot.c               |  6 +++---
 6 files changed, 66 insertions(+), 3 deletions(-)

-- 
2.98.0


