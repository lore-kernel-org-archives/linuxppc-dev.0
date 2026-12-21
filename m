Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60F6606A33A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9jDZpKI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTS96Vxbz3bgq;
	Tue, 22 Dec 2026 06:52:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882745;
	cv=none; b=ZB38IXQND7V3p+LnHZOPx0H0Z6XpIFPJ4IZy1ecj1xqvyaUom8sQVd0gQaSFS5DvHoonDmplXtozbkwCZBO33Je/iga7U1y0ruekxS9XJiexOBTOjPMMD34kHOIfSDJN5Kq6+gg6jmAsEVBfljeB0lFqasFnsxX1eonsA7MVaVW35yfFlzYQxuSxOy+w759nYPmUU8A+Wh6mP4LT4+aN2Gg2+JfKUoNez0M+dr0cKwt9xurreuo59F26G5JUqBgeCy04LSIAInXt7HLaDPNfRsRRkN6EI5GnwHThgPqJzipwFzpf8RImIQaPV1ogtz8CmrLkdMbvOLKaMwyyne+cdA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882745; c=relaxed/relaxed;
	bh=km92p2jIvt2rSoGMWPTc6ZVqbhjXwWPRoyqbLzml/KQ=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=Zs7fYEsUMMGmUw0XiMYcoM2N4CfLZ/fXpudmgCOdpVcT5PvTQC9tMzBigt90V60B1chKuOz6Yo3l1HVEEnygyxcdCiROphg4NM83+uz8H0giEOiF+1nF/kzmvhR8141mqvx1/GIueQWdQLVJRmBtZAMkxnVQdFk01bVrpvK1Nuk9Zmzfx9h6/QTSk4i8zQYbAHaRoFtW/8t+G59+4CPPlk0pVAHT4YfiF8BSK7+ilApyHzoWwTBAHAJKb0EEt8HhTUDh+BYbJqP3BRuYCsGpnP8QzMJW7gwTWbe+geE8IETgV8vp1XTRrZImE/Yxio8qn0y1D7md0/lOWceOe6Q/lA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9jDZpKI; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9jDZpKI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52b.google.com (mail-pg1-x52b.google.com [IPv6:2607:f8b0:4864:20::52b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTS81Gp1z3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:23 +1100 (AEDT)
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so22727a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882741; x=1798487541; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=km92p2jIvt2rSoGMWPTc6ZVqbhjXwWPRoyqbLzml/KQ=;
        b=j9jDZpKIhRkoV7FgXEd3twgE442gE0Ih62hfcwRa6gCYEC6eBP1CTOWY/jFwmMilgT
         OXMxlff6VojBwXomW139HRJ2zwLcfgMKIgy7D25SDwoVTgzBs5iDW4S0WM6bv1k4iw3J
         13ZlN5JmacwS9Hw0nhpC1l63YawAp/XeVh2yLiw/RC864WRCDGNRKC+5PNFXcz76mSYw
         glHY5BJsxyhMh0Z1N7Jt49tKyHc66N5tkWK5z+ms7eIninaBpqdhF++Hzw9NdvJPkVNH
         2snH7O82cM4CDbNY9FCWCqYe86dFCENQZ9rl68REwv8B6ur0Kkb+VIzYZ2p5DcYreciU
         Jn4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882741; x=1798487541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=km92p2jIvt2rSoGMWPTc6ZVqbhjXwWPRoyqbLzml/KQ=;
        b=rTQojSYBq7MVqR/yc+E8iu0R1kzRpYw9SePVlaUFZShQVUXPVRiCn4rLVG1til20gk
         LNxs5xaNWiE3yC6p8alb/fGzA709awnFyw35D3TO0nrFOfv492+y2j6PYLe5XzzF3L+L
         KS4OJ4rtOrhSlYLYfvQWtGQ9fTISP8xS8880LhU/zcq5mtxIqYnRjA7/A0yLz2+tRH6w
         4nd0DedUe1+U15jhtMSNP5OUQwuQxtfQWFNRGSevx/H9vd9j0TDgd90nFeGCyT80g+7l
         f/m7N/Ax+M5jsAtGsaE8saxFcGutz0QUC4eiAgPWJq3RypMfTUeiIe+peM52kzdmEpBD
         G8Ng==
X-Gm-Message-State: AB4q+uFmPhfsQXdWW8Ui4TLczLxdJzyvBOvZBhIMHM+09t1kyfhwuqBh
	3VA+T4XEG+orNiPEtt0IHAqMAb3pEePXm7OVyZGBD5P60YPHp5CRqWDJvBwc7Q==
X-Gm-Gg: AZFdTZfBb0ivUU/q98t7guwSeJtFxxgdL3CrXbC82bFrQaamewBrIpk9aawpIjs2RFv
	jeZ893JsFfOtNEu+O7Wl2Q0DLGQR2xXZKC8ECeRkqNwkBVmnR8LiPlilZMGQEcfF/hvuPVZO/1v
	yN3gQ8vJjv5HKGTRbErXQ3I0TOtRK1CUQVC/qAF9qV9jk6BPnEjZMuK3s0zzq89fgFNubso4pSF
	JK+3IfqWmE2X5NNdEW8aXx0MADIBaezatxImTmMAaMJXH/BYQ9fEmVYMdT7T4FyAZOH4ZZvrRZP
	n009qxhTYPaN3tjKnIiu6DrYuDdIOiUsjzsfMhymo7iT2MySNehMIzE2Wq8LTcZ8rbhIsaVdip2
	efqIxMHTlaTdbdIGwn1GkoOdMToNuVc2cfICmj6GHUUYiIkB1Vgy3M0PBR4RngQFmNqwRJYrxv+
	wotec0Cmr6jfSxopI6nPUInCsyZwFhaYeEq46hgK6D70ZNS+4T87grrC7ghIDB1fUtYHiZtF3RF
	ytBNzvLGC+FkEom3o0PQ/lN2kWlU1tnwuaovWyz+BrljE3jP58jGTa/5ggB+eEZGYUI4PICGgRW
	HGKF6mTO9p+CXE5p/XAbdp/+ll328Cl7zi6vvChSFG+waNNfkVR/Vd3iOLKLJoUSA1AwWrUGIrB
	uaw==
X-Received: by 2002:a17:90a:e7cd:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbaf058cb9mr704083a91.37.1797882740803;
        Mon, 21 Dec 2026 11:52:20 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:20 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC 00/10] powernv/memtrace, pseries/hvpipe: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 01:21:10 +0530
Message-Id: <cover.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In part-1 [1], we enabled Clang context analysis at directory level for
arch/powerpc/{mm|pseries|powernv}. That work enabled the checking at the
function level for these subsystems and had discovered few real unlocking
bugs.

This series continues that work at a per-lock basis. This series starts
with memtrace and hvpipe drivers and enable Clang context analysis for
the locks it uses, by annotating those locks and the data they protect.

This work has also uncovered few other bugs in both drivers.
Posting it for early review. Meanwhile, I will test it on real PowerPC
hardware as well.

Note: This series is based on powerpc's tree master branch.

[1] https://lore.kernel.org/all/cover.1795147055.git.ritesh.list@gmail.com/


Ritesh Harjani (IBM) (10):
  powernv/memtrace: Fix error handling in memtrace_enable_set()
  powernv/memtrace: Fix cleanup order in memtrace_free_regions()
  powernv/memtrace: Don't free the trace memory while it is in use
  powernv/memtrace: Annotate memtrace_mutex for Clang context analysis
  pseries/papr-hvpipe: Check for NULL return from get_pseries_errorlog()
  pseries/papr-hvpipe: Fix hvpipe_status race between read() and IRQ handler
  pseries/papr-hvpipe: Return -EFAULT from write() on a bad user buffer
  pseries/papr-hvpipe: Hold the RTAS lock for ibm,receive-hvpipe-msg
  pseries/papr-hvpipe: Remove dead code and a few misc cleanups
  pseries/papr-hvpipe: Annotate locks for Clang context analysis

 Documentation/ABI/testing/ppc-memtrace       |  10 ++
 arch/powerpc/include/asm/rtas.h              |   1 +
 arch/powerpc/platforms/powernv/memtrace.c    |  81 ++++++---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 180 +++++++++++--------
 arch/powerpc/platforms/pseries/papr-hvpipe.h |  21 ---
 5 files changed, 176 insertions(+), 117 deletions(-)

--
2.39.5


