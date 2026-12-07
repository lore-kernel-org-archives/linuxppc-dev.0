Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55015606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 20:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8QcoUAS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjvPw0Mhlz2xlh;
	Tue, 08 Dec 2026 07:50:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796673050;
	cv=none; b=GBnBs9qKhL5Aur9vfP/vt64EOCvxearxVro+1ym2ZLtwsiuwVYbsC6V2RG2p1swHKdDTs2f2iGsrwgRlYsS/FQvZ4I8ZLKOKgj01z5zfuTUVVRzpkCxVZrkGUAF78Fr32g2PWhC5M44yP5/d2wFvEnkIEb1sdpIYBvkw4IFUHdWbliZ2jZ9vo5QYc6krLxA5KXTO1qyyxR81BZSsVtMW0vREMacSwDnL5Zy4oxslhVaSE/miso5c5JKdiw47D8UOPa8Z3shdWLNsCkANQ95xPb1BztkIWzj3IF2+n3WhdfzxvMJ/8N0THL/BlQcecAkQjwQ97GbEDuCb1JQEKvN+6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796673050; c=relaxed/relaxed;
	bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=HEozVRj2xvR2MYG3LPCHVyMbJzihq71gqZ9BfiqWxIN6U+AnkjBLwSghv/r31JA9fLzLR+vzSVvidlibbag69ZE4I4m0QQPIc7jPuCiEbBpuLyfFTRteerWG0WbYyLq05uXmrsendito7YO8X49gFlg9hDpuUy1GPlMSx4m6vHcTXgGC/0mb5fFPuc2ToVe+f4wfJEoh+qWRE/ujNgdhGJvFSnexlSSJLNhk6L2QKiS+f+zAQHitBB0r4w0uzeBpD0RPbGv0nUKTkiL7WWAq0PIuSXON+t25S3ZopY1GQL6LCqSM7IWBLw8HG7DIVGHGGYElg2ltTwcVB10vhNcMCA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8QcoUAS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8QcoUAS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72c.google.com (mail-qk1-x72c.google.com [IPv6:2607:f8b0:4864:20::72c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjt4l5rbhz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 06:50:46 +1100 (AEDT)
Received: by mail-qk1-x72c.google.com with SMTP id af79cd13be357-94a7badcc59so363062185a.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 11:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673044; x=1797277844; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=w8QcoUASdjdi22Xt+CbG1rcI7OO8GXR2KWFbye3t639+4R48fFCPkitw0AiAJzu2D0
         TInL2vsljudB+y30Ck9DxsFFvkrBm/21o7dTbKInJmCSWrQifQmGp5EVKZeo/DvmGRcV
         Xf+zthCs7wK10nT1gCVoI1C3QLYbjWvtimcSfC/arh2gzxhnobJFwyQ8d8HkYCrBfaqc
         JDe4VT01rEMez9jaWd1FTNFsPOBMx7YB93LgeUzERp6run0Nt0YdTX6xfjhKR3/2xqpb
         pxiscwwTVuoqVNXQjupLRg4F80wZo0Rw7Ocy9MpNh3ex3TyQnrrSsGw+OyLmq9mnZ7o9
         67kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673044; x=1797277844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=nwZobNxWvHcKGfMOvxOfOG5nDsqZ2cnrTBB9E0hxVT33GrG+kCv7Wmo5sOS9dgaFCa
         bzdJWB/+z0cMpjTIus2tS8sw2FBN/rYlMDizHTBLQpPnGomvUcUfdHtA//oX6loMG+BX
         vCfnaYRmLFvgBowAz8xDaax19bez/x7UgDeUrixhSUT8Xkgog0ruhQGM4g6EEvc+IuWP
         a2f8YLa3A85+MlGIPROS4A/H+VRt8hTGEA0aOLL+tqi/9Ci/FTp5Qoai66PGf0iXckC3
         7nJco08Wka8w9c6lUdmzUHLkm/4D8jeAm/F9uENxFpP/8Ua9hNF9Iw4C6VCloUv1p7E3
         sY1A==
X-Forwarded-Encrypted: i=1; AL+hErFIYu7x43AJ8Zyeh1YyISVfaynnhH7nqItnwOieV+TWTfY9IcQh3dfpadxajG5ucPg7WtFXYqX7hJ+69SE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8Hg4hq902+uCYcTdkTB88rwOKu1xz9mwDn04YmXYEcW/GyO2Cg
	mMGNBChaWOWa0YH/+YRCTmDhSEh5jcO/OpTogsaKb8Ika+7r3m8m3hHJ
X-Gm-Gg: AZFdTZel7ThWFQ46bJAKa2b2m0Z4HPqyG0HyPMAYBi+SuYiaNHK+GEITXhMZb1kbvra
	CRx6LJ30N8DBk3GNd9OCy3xLcLfHfMUOdkIinbLM34gU7Ua6tWMr1zo935hRWs3JgJeO4fI2bm1
	sVMuic0B0fmZreVCYbEohPmJyZEAorwL3LGVmJxuBRj7dkOuQIb4Jhdfd05J+utMpD49fAHaky0
	ML003VtbT61Mubpv5OjAgQEqDLjX31TjfF2AHBFlkpB2VX6cH1zfPlQW63j/JiFXip/K293/FT8
	6MxACIDa1gkv8RzupezGzfumEjJLkmYf91PtRFbA5nEwBQAulS3h8XCfZcVcfpnZaTyZhEgxOUL
	yYvfGv07SQnzByeTehhQe0qAZxE3q2PlYAhwNbWOoK8Ede3vVeHDW/WImFLtGAaYeDTPNMzlHK2
	DjvTP4ToNHZkIRMzgl044nfRMlRRkr1S4mP+iWwbAQs1SE/eBhMZWbISSPAcBQUxT0e/m4o8ucF
	S5BY6XaLagfl8oxRt1f/C+1PnLOQI2726r1RVoOpT6GQznbSTdagn+qmCHDDeNi0G43xcxDg4BO
	/GMJcWHmj7NFnxopgBocajzp9NEA7azMgWbhVQ/qmAgi09fodppPEXIMrFznlVv4UT9jAG+661q
	qV+h/kKwH5U2CpYvVY442iQRwVDK3pNLvZcM3uA==
X-Received: by 2002:a05:620a:a209:b0:94a:a844:6481 with SMTP id af79cd13be357-94aa8446542mr493712785a.26.1796673043545;
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f51b655sm1001366585a.40.2026.12.07.11.50.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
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
Subject: [PATCH v2 0/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 11:50:35 -0800
Message-Id: <20261207195038.15302-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline before the node that holds the real address is
on current->rethooks.  A stack unwinder that runs in between, from an
interrupt or an NMI, finds the trampoline address but no node for it,
and the stack trace ends at the probed function.

Version 1 linked the node first, with placeholder values in it.  Masami
Hiramatsu asked for a cleaner order [1]: save the real return address
in the node, link the node with ordered stores, and only then replace
the return address.  This version does that:

  Patch 1 adds __llist_add_ordered() to llist.h.
  Patch 2 moves the store of the trampoline address out of
          arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook.  No change in
          behaviour.
  Patch 3 is the fix: prepare the node, link it, set the return
          address.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 214 of 59777 without the series, 356 of 53630 with
patches 1 and 2, 0 of 54696 with all three.  The kprobes KUnit test
and the kprobe, dynevent and ftrace selftests give the same results
without and with the series.  A KASAN and lockdep kernel with the
series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.
- Patches 1 and 2 are new.

v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (3):
  llist: add __llist_add_ordered()
  rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              |  8 ++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  3 ++-
 8 files changed, 44 insertions(+), 11 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)


