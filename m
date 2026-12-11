Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609B0606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 01:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViHiEGeV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlt1s6Rjnz2ykn;
	Fri, 11 Dec 2026 12:55:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796954113;
	cv=none; b=Xa96BGoB2vKoUhtO4VykNmWMsNn9Lya4bPBHTM8TzjHSG6HUUyi4XnoGnxmI4OgpG7T4faRXLOZ9zu/ynp/4F7BLplMD9rmob4yG8J/IVSApUTy31s0t0N6nJ/9D0TIl5Gj4MnVYbMm2jh1K6Vhbn0ua9R3/SBYv45tk/e4MwU5l1oVhGQ2mPPbQutomJoJbjSIvJrue/TXktOoDad7RfYIDe8hA1OQ1FX4LlPK2/7DQVlX70TyUjkNhX9/7f1otwM4CYpHAYdPIsKvUxVSLhuNWevjhF7Fz4kMV5ceR51R4AHroXYMIKpXpqWZoVol0Re7o0wU2K74WaGc/dYKgpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796954113; c=relaxed/relaxed;
	bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=mncmF7UzjbcPNcXgB+M64BKtW11XhMMi/IgB02ngGihYQsmO+yxnuRgvTuO2m61/iQtNaOsKQp8wg99MVJ7o4pSm82WYK/ETPu7BJQxQQMTLd+2RCalvDqo1kK7hGgnB9Yy8x5MF/gzMvM2Tjn6Psp097rMuZj7iOg7riAd2IODC2uj47wzGR4RYAW4iuyoDPhVxKZA8yCqxLMcffEzMlx0IdhpghMUZuttOWGl6CsReYf3xEoQYay0zzlkV9cjy7jy7Q2u+LyV/khoxtboEBqiTp8uetWJsS888sDyk/EkO5tPed7xFdLNPUl08bxtex03hh0BqQEL8WnSKlyGehQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViHiEGeV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViHiEGeV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72c.google.com (mail-qk1-x72c.google.com [IPv6:2607:f8b0:4864:20::72c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlt1r1YyTz2yYY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 12:55:11 +1100 (AEDT)
Received: by mail-qk1-x72c.google.com with SMTP id af79cd13be357-949dcf80821so42132685a.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 17:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954109; x=1797558909; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=ViHiEGeVvrB9exNsnJJ4P/wC6hO3xwhcTb1inEF2j9NvjKbWXlEdqQuJVJamOwEuCr
         hHGCnu5c67+wwrplfzQDpqc/vHEyFmq7iG/9MKfLfBRJ48b+QA0CWWOv9CF2zgEB011w
         0ndc1ehPUdZ1CAnbXvmrRyjCctGV4KB3QbLIe8I/Q4CDDZ8C2tl8L4vO7ZGlUr6rwgPW
         /Ncw5dYnwx6OkqB5Qx4VpNbeViHoRtiEOvS/uR/Ps8e27kgkyWftm5cPMuP9xYo90/2b
         eMkS9M5A5Y8G0VHH71qVmUGZijZpirmRsHRVHLnOBdFmryal3/vtmOhXifi7cN9XGWn4
         fz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954109; x=1797558909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=EZXyUo6JqPJVdSoLRaeYcNppBMJlxKgcNahZMoWlu/4uOVwbKxNjsV3GRvhESpEtnW
         GEjZp42w3a+g2+nlaTy8x/vTQUJiPcAUr6Qb/GzbT+xWOurtvRLMZF3PeuQKXKVJxNFc
         4DIySeK2CLEekna9QmpORR/ZNVXeqaVTZKIk0Egk9oB1BZcnDITEBSxYa95V99zMJnGK
         M3nJaHlscwJt2Zu6t94Qs9kpWVUM0VUbGK/49TlH847V6XZmlXbJEqxuWYJvyc578Zwq
         oFKC65pLvi25gIv/WVzhOb50kAeC1UAqlB/0UUCgsrKa/CLx5ws7CIYWMKFntYobJBi7
         A9PQ==
X-Forwarded-Encrypted: i=1; AL+hErF7uBf9ggMsthU3LO9OUIk+B8x/ZC/cyn9UsFCJtFqAjPw0nX41qnM32JsvJuWwJdX8j+r5kUj9BWF/qwI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+YItZqOZOGkvg3qcJwoR4BbkH8IL6irOUmeLFGOJ98S+WXzuCX
	f586B2FugPrKsxQZME1cuejLYq3aEzMOr5nm2O6CAG6ygg2rXED6wxSb
X-Gm-Gg: AZFdTZf59EHinj2QD8BgfkNHnow0v4j9cD+KjLlcszpqV5W1TUZBqOplWRxKeSM7Xhd
	x37gqpbVJRrvjr8uM6SUwMo1ZLSnXCyf8L5rJDI645xTTCInRBhA9iONadfbj6iNsGeqlInvZr5
	ezydyzxT81zEtAJSouAgx9QRq3mvGllaunfDbbQjBl18ZxYSVU6kTsE2WswkQsLsoEozpf07mqJ
	3j5soMgSlBWzfkgvjA++qzbBfOXEUTFCX5h2myxs4vMSDQDj2fP6OrkdDohph3EgZQyHLFYE1mn
	83o6jbcMBAU3pXihiMjj6nvc1M+RwOF0+SwBYGs4z3Wx5vdRxHSIjN9xWw1K+OuKaeal2B6Z07g
	3MbvvsZblvMs/SGWGRfMrRi3D/e/TBk1cYJI6vEyXaBVK4nxB5iVYDZTTqMSWu+ZXZEoRNoWw2S
	c4P2dYZQiaQw4eAuCfINcLyHUtpPyipwx6+lf7y33vKe+VNWDbBvgh/JsTUU4Uh0v4yrS/Dq6y4
	66DxBX9PDpl+7RstHv5jdhIYpphOyj6fc4jMAHaXn/HxiSO0cLmRXUKK5g1gDnlmkMDPBPw2ask
	40IzNWuAhXqtqowNSRz2U7cQfxR7DDVse8hA5Sbdf1Vfmpmdjn55zGJa509NN8HpQzqidVSsASR
	ww/t8XYeDwzWv9kvakDJl3kG4xwBawh1ztVLCxkuvMhRQVj8oMADgn/0=
X-Received: by 2002:a05:620a:7084:b0:947:90cc:f151 with SMTP id af79cd13be357-94ae6b0c64emr156422785a.7.1796954109158;
        Thu, 10 Dec 2026 17:55:09 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:08 -0800 (PST)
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
Subject: [PATCH v3 0/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:00 -0800
Message-Id: <20261211015502.55084-1-evanfengff@gmail.com>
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

The fix follows the order that Masami Hiramatsu asked for [1]: save the
real return address in the node, link the node with ordered stores, and
only then replace the return address.

  Patch 1 adds __llist_add_local() to llist.h.
  Patch 2 is the fix.  It moves the store of the trampoline address out
          of arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook, and links the
          node between the two calls.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 415 of 120527 without the series, 0 of 121677 with it.
The kprobes KUnit test and the kprobe, dynevent and ftrace selftests
give the same results without and with the series.  A KASAN and lockdep
kernel with the series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.
riscv64 and ppc64le were booted with v2; kernel/trace/rethook.o,
kprobes.o and the arch rethook.o compile to the same code with v3
there.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v3:
- Patch 1: the helper is renamed to __llist_add_local(), has a
  kernel-doc comment that states its rules, and returns bool like
  __llist_add() (Steven Rostedt, Masami Hiramatsu, Sashiko).
- Patches 2 and 3 of v2 are one patch (Masami Hiramatsu).
- __rethook_find_ret_addr() reads the list pointers with READ_ONCE(),
  which the comment of the helper asks of a reader.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.

v2: https://lore.kernel.org/r/20261207195038.15302-1-evanfengff@gmail.com
v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (2):
  llist: add __llist_add_local()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              | 22 ++++++++++++++++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 8 files changed, 61 insertions(+), 14 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)


