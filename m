Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1AC606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 23:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=foMJlTH5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtZ5R6JYbz3c40;
	Tue, 22 Dec 2026 10:21:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797895291;
	cv=none; b=IoYKUS3skkOti1W1i1oRkbmBjdv9kBg5C19j0uV0UIKUrp4jehQ4yLqadoyiXD/dD67Ssri7WeM6oI8GIr4yXYDmsLqgK79bpXiaXilenXESMCFj7KUq+ecffkoBvWK7SqbKS4F0NDRv2aE77sL87i6INni5am2E3RolbcQVOIr1QRIQ2T/xvgduaxDwOsCNODJFlCVzy+tVehncGMbIgz7vpmVZWUqL83LV7MrqMOPbW1A1EnFRAD+68sMY70jsELpqcwr1JkGi5GdDe37UZ16zht6bpL1hxltJI+hb25rZOnpQolCFkXgejhcBv4Es1HgXx9TQXPiP2pCg2f01Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797895291; c=relaxed/relaxed;
	bh=U4ynU2vLJToRZmRkBklDAnqsdD9pQDhS0zDu9uSg1OA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ortRR6YzuHnxjOYYIyjL3/1BKMP7QBwHbO1ndrqKK7Zvs6emOjyIEZcH6iiYglp6tjj/2/TNCbdGUEZ2xIlCswcftqlecpgE6tXk5FZS5zVE+m+jmQvRpC5jGES78BYabVFX6KhQ7xUFMr+Mi4fhinVpNbgWUFVUXJwotxlzwGOWViQPmcuHsLxp6KLKFwFQI/+TSq+VKNDpQnFrm7MwCwb7yx2EVHgTRhV8/jYynejlyLO74m+wpVT7owiYvDL0nQzkL3/1WER0b7KD9en8gv23rbgkY/B6RQncKDIuOBkehp5osb0Lf3B2p25At7nzZV7gKlWnztPlppsmYEfwUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=foMJlTH5; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=foMJlTH5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com [IPv6:2607:f8b0:4864:20::635])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtZ5R066qz2yl0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 10:21:30 +1100 (AEDT)
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f596345d15so1467675ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 15:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797895289; x=1798500089; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4ynU2vLJToRZmRkBklDAnqsdD9pQDhS0zDu9uSg1OA=;
        b=foMJlTH5dfU5iz0oC7nNLG+TIo7u6DoF3IA+v7AY4kT744o648wWC9acdDHmle6cGb
         RvR5RqEhQsC3qDJmHC6x0gfJMHRxfv4R7eMRYmdktwVPqcFEmsVQ/NlT63611p7q3Aqw
         6GB10Lw5RB+8KwW4IC0CU34VSKlhV9jeW7V83EVSMq4MgMq91/KkOtD1lFPlGm8+ipRo
         g0ZpJ0dddds6gdT4bHxT2Ki97ckyq5Q69xYVnXfTUk6YkoeGpGtPPOdGBeVGVnrrBZmg
         u1X+1FpREqLQwVvKixohyd/VIZrlAxEG5LpJ1Ec8Ptcw3Ilt3HVQ0iFgTSVxssIzvXUC
         Tu2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895289; x=1798500089;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4ynU2vLJToRZmRkBklDAnqsdD9pQDhS0zDu9uSg1OA=;
        b=U+fc7uMnTSOUKx/ZZ/bCxrG6zosW9LMSQhOl5tb/qbGUUQJX/3rlBjMe0iOLfpY2X8
         hmpAMl7RylGhpUZyS10l2t9jEqoYWS0TRk7BhJnxXoS4Ly9ldeNWwNBS5Kwoc+3Qh4yy
         QY8zsIiXcOzJYLaEUb5WL013lfy60TP3K3Sk5BVBbNq9OrVL2Yl86ds+rPoDFqgnyrIA
         qlPGwy+6bVzQcW3owgXyNIdg4Kk2TsBCDo3FtJ1b7821k3HbfYPqh1VM1OIBkUKjM6d0
         91JQlGR+e7Q8uQj7Gf1m4q1VXUYV6XwYwW52s4BOtz/1vttgcab5DNBHB7gXw44Rfk/g
         3ZCw==
X-Gm-Message-State: AB4q+uGOZbBtnS/kjz5bqan3J6E8Jn9SjtQr1serNxHYgB2n/ybxUvXP
	9ruEBoaCvSqWpBQme6xkxqYzS6/DfCzutfH2MCOBMK788Mh6DGcTNW+cgS4kuPrmnijguRluZRJ
	DNEa9mYXR2w==
X-Gm-Gg: AZFdTZcm6oiFM5RpAYu4vzUXLQpRxI/rzewbYhbdJltoVdqjxC2QICVK3vilgJGHCzN
	oYzNJ0fI0poHfTLKbgidcKVjvrEEd92aI5qzMj2cOtJh5+h1cmMxxPtMA46yxtVFd+9O+eGnd4r
	EDCs0FLUgJCZsPPj32s44ineLKkXxz/WwFhg4ljQv5tD/tCrZGtGuYJC+zaI5nntAFknfqr2n8s
	mO6oajGzKijgzusT6udh8sd2Bzq9IqjPIBBy5rORhc6NI+EUHJUpd3v8tpljgUNiSpiumYUrv2n
	N9GTbUweUqjNL4EjFZoJNxexNxC6BSG/Mx006TC0+K8X4X6sQu1xWTBIDWnxXqVP0M62GFW8egh
	YZLxtAa2VHRcORXr84Yzw4mcGBInnssRsw64jnOdKqrIUSzoF115GImeBeV609JmopwqcR24QTS
	XYmlwRIjqFsWqxvp6RQWe1yK7MaaEcucULe9+C9eTCA8guoL58sSJSDVoWN4PVi2a6g3nXRekdB
	ybMZeYDauYVeX2DKTZgCeRw7Ovd4oXl3lvalOwqmjcP5e2pQ6+7I3x4HiUGXSmX0+Pirh+j3QyG
	x4LknCcwtVwiTntPWz4Joc0j34utowcqwp11BCjpXB7Zp43DSajxbAIHBWaikKc3tWuTu+nk7+J
	wZXCWPSydi6ftiaQ4+RMXzahGP1J6KrQdGuYhoOiVFSj7buIYm3sqAVYcRTiSkiIvNhKgeWzDpp
	QBu+GlHhInZiailX2FHZumDWWODDwaLqN3ivHt
X-Received: by 2002:a17:902:e804:b0:2f5:a16a:1862 with SMTP id d9443c01a7336-2f77232820emr689385ad.40.1797895288711;
        Mon, 21 Dec 2026 15:21:28 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm54448395ad.32.2026.12.21.15.21.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:21:28 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/2] powerpc/io: Do not order every read in _memcpy_fromio()
Date: Tue, 22 Dec 2026 10:21:05 +1100
Message-ID: <20261221232105.3275-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221232105.3275-1-8@tle.id.au>
References: <20261221232105.3275-1-8@tle.id.au>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

_memcpy_fromio() executes an eieio after every access, which orders each
read against the next one. _memcpy_toio() and _memset_io() have never
done that for their writes, and the generic implementation in
lib/iomem_copy.c has no barriers at all. The function copies a block of
device memory; nothing depends on the order in which the words of that
block are read. It is not used for reading a FIFO at a single address,
which is what _insb() and friends are for, and those keep their eieio.

The mb() before and after the block stays, so the copy as a whole is
still ordered against the accesses around it.

How much the barrier costs depends on when the copy runs. Reading the
first 32 MiB of BAR 0 of a Radeon RX 6600 with memcpy_fromio() on a
POWER9 (Blackbird):

                                 during amdgpu probe   desktop running
  before this series                   12.22 s             58 s
  word accesses only                    6.11 s               -
  this patch only                      12.01 s             10.2 s
  both                                  6.01 s              5.1 s

The probe column is the call in psp_v11_0_memory_training(), measured
with the function graph tracer. The other column is a test module that
maps the BAR and calls memcpy_fromio() once the system is up; the result
is the same for ioremap() and ioremap_wc(). There, a read followed by
eieio takes 7 to 15 microseconds depending on the kernel build, against
1.2 without. I do not know why the barrier is that much more expensive
at that point than during probe. It is not ASPM: switching L0s and L1
off on the link does not change it.

This was proposed before, without measurements:
https://lore.kernel.org/linuxppc-dev/20250128135711.1625747-1-julian@outer-limits.org/

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/io.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/powerpc/kernel/io.c b/arch/powerpc/kernel/io.c
index 03b194e6421f..ca20eb605302 100644
--- a/arch/powerpc/kernel/io.c
+++ b/arch/powerpc/kernel/io.c
@@ -169,7 +169,6 @@ void _memcpy_fromio(void *dest, const volatile void __iomem *src,
 	mb();
 	while (n && !IO_CHECK_ALIGN(vsrc, IO_WORD)) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
-		eieio();
 		vsrc++;
 		dest++;
 		n--;
@@ -177,14 +176,12 @@ void _memcpy_fromio(void *dest, const volatile void __iomem *src,
 	while (n >= IO_WORD) {
 		put_unaligned(*((volatile unsigned long *)vsrc),
 			      (unsigned long *)dest);
-		eieio();
 		vsrc += IO_WORD;
 		dest += IO_WORD;
 		n -= IO_WORD;
 	}
 	while(n) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
-		eieio();
 		vsrc++;
 		dest++;
 		n--;
-- 
2.56.1


