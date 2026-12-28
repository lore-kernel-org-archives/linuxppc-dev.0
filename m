Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FEB606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 12:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/gUJYqw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyZgM47VFz2yMk;
	Mon, 28 Dec 2026 23:01:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798459279;
	cv=none; b=JyQ7b2cBHIMwIMvdnYwfJVMMsaynEghoJ/HeLv2/aNXYxGEu7DUe+ZpRxKhTnQV1XaAus/Xbgy3nCkpW2JYM0RNvzw8CEpsWHX7u6NBHqHFSBZnEVv5Gb0+BtscOsIBidL08rvPE/DK9fV5tyVM8b1Tw1I7AGiWuwvEYVozXS/tueWXPEK0CK8WtluGUaDif6R5n4TVnZ38DFQgg853scmomcSoUdWpeG91j2fL6t+hrZwjoAM5+hAmhFnW4AdVOZAficqvkKmOLLW1JjvebMnuJ/OtwOKjcogc9eeppW3klmcH1sVlrqZce90iXy1fo+xilLF3rGto7TLOWsURvyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798459279; c=relaxed/relaxed;
	bh=QNT9VwjAxNokW38lorp/+25GDWU1GrQVPFznaCutX4U=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=nbzDnEhdy1nXEOTiyqKu6f9c8Sd9TKp146Y4JhExNahgI91hIDcP78gls3IA1bgbVgYyuQWWY625KwDcmQ+DurGFgvliJEeOLEkGkJi99Rhu1XTH5zxU7gsbD0n3GewoXKUOLnwvuR6lJly/giquyq5y5HXNvhMMXWqgHdVW/9sGi6mSk7k1cG4OXxwg3Rg758qyerpN7c7Yn4n1PqnYVJxZU+R4Th8h6Ago+7wEHjDkAuEL/5oXCh8KdC/q5HE3YXPtYFjM/RRfSr86sqKA6affpv9HMuSxUT0eBjv/8JZgGfREjJZoLDvYbDKEM2a6XqnQIMSY4UjNki9SUW/QMQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/gUJYqw; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/gUJYqw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com [IPv6:2a00:1450:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyZgK2ZT8z2y2B
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 23:01:16 +1100 (AEDT)
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso3664045e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 04:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459272; x=1799064072; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNT9VwjAxNokW38lorp/+25GDWU1GrQVPFznaCutX4U=;
        b=V/gUJYqwHXHmdZdRkqL2ZQ0/hS52PnKf3FRQVbZXjRgxWGdBA437NVp/WsYVq/k+4W
         NKnpGi7OQjSuGv09zz/CwHU5dm0v1EX/nGSVNTarfDnru3TKRke9zi8fspJj23kVIuyN
         byyvGE2m/XkLgqNU4vIC99Hp3DT4fOMdkmr6euq9hAoE0uZ0uumO6j+wA7BVj5hhaav0
         Lz/ATMLpCXvCHBfIMxKTcAGuXlN/UK3xy7Q3/p+FUdeP8nQ3dnyOX/lzFIsMVhdyf23d
         7jkSFgvWqJ1UbicaINlKqhfU2sIGxPKLGVM/l5lH/Zv5FlpxvgMuqOX17FotbxYVks8C
         8FnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459272; x=1799064072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNT9VwjAxNokW38lorp/+25GDWU1GrQVPFznaCutX4U=;
        b=EvZNMMZUUgSxTU8cduiX0ri1wtn2GPAfnbwDlIXxlOOXJuosI0pxH9o8uOyDDx8vLA
         Wtktu9cPb69kMu118yZGoWN6Zu76eOPjI1HH1Kkkb5efv8kJG5GkFKpG6entXQesShaM
         YtVsF4MOa6F0WUwZ0tVFP7ucwPeoTJf9OOdii32jZQJkcWoPviQj1c2KclNFfz7e2eU4
         U1lt4iU+mhkRuDNhs1hpqpeXUdOpRXnvugLXsLWGr7GS5r359Fd/B2FSi5QqHFCSkb/w
         QBZ+GKMUvRrRbfhVZX80Rpm46cMQ38X9qDRcBrfPDO8I67Ph2iF+InWGj7fdtpzXayy8
         Cxvw==
X-Forwarded-Encrypted: i=1; AL+hErHFAGRyM0NIyymyfaKcIZSsnpYD8KCr/qx8gl8kx+vhOqWsRyTZ3tZCvkOtk7oxVNDLvsDrGz7RMaLNE3s=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFr7E2JytvyHFMbxQKHhrjOE8r5XpK+/WcjmZSoDINMm8Od0vBN
	1iilFp05S8oSTbYkPF/FSpQ6lWmKWIzLK4VNxQRDCIk4v3WrQzWaouoy
X-Gm-Gg: AZFdTZcBAAbOox5JfPJPCBYxscQ4Slauc10LVDTO0gV4DNIA28aP+8uVGThoZQvzgmA
	fdVC6VqQY57viwNK84biY5Ez1H4Jk6Mu1u9BCimn5oxKwimmLophdweLI0gDgQIShr/2alrN7pm
	Uw1KyI56yYYAB/xkfzoQ/48ck8u9qzJpXOTNOG72XbU4P/raXbiVhYhJgZZcDuG2b5QiOuWKKtv
	UyEnORTMGEI7ZeI9AVKLv0r9AfvJ006NlCmzI7V3/CDokkmmgtMy2BnF78hmbbm/2FV4C/nzVPy
	mezTXcT+q1YmlcfJpicM8S13LvSNoAXQkza7pikf9hitjvnL96HDtw5pJjY14rvsDINZaEfGMjT
	CBWUqvg6aXIGcUCXhDCpFBz2lP/cUj2CWlUXm+IgSRpADJMUvZaBInWfl5YmIOPj+RbzRGGjmMK
	Q83a8O8JlfzDXqOM1QvH7tctzybd5OLflIlKT7Rk8JNB8C8H8PNVrTIS+Db3q4jb90LmLLstjd5
	OVhb7uiLVC6NXVHOxL1mwPQtSx5z+09WISkE4GKAzS/hExObW4/id+zVZdr23+vXv7ThLTa6Vh3
	7rF1oUm+BcaPT9id8JBwz0JDbwC1aYrDbalWiZh+BERr1trEeFF1UYkjfEuazQkXY09X56HKV33
	EnOdlwsk7m4vgITPKt5yGhq79MzxiWAdlJ2dlhXPbGuXB0sOjF0+ggX3wuaLt8EojDK2DCCCz/0
	W6dKZjk/byHuT0EE6+uH2B4b74nAKuYHXutzOpf66dYWb4Zt8M0l6Uw7eVoPIL/11jSVmmI3ZQo
	l0m2G2tTKJACbI5ICCi4Jgk
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr222880765e9.19.1798459272328;
        Mon, 28 Dec 2026 04:01:12 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:12 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org
Subject: [PATCH 0/4] powerpc32/bpf: Fix signed loads, division and BPF_PROBE_MEM
Date: Mon, 28 Dec 2026 13:01:06 +0100
Message-ID: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I compared BPF programs in the interpreter and in the JIT on 32-bit
PowerPC, and some of them gave a different result.

Patch 1 fixes loads that extend the sign, and patch 2 the division and
modulo by a power of two. Patches 3 and 4 fix BPF_PROBE_MEM loads from a
bad address. There the program gets a wrong value, or the kernel crashes.

Tested on a Turris 1.1 router (P2020, e500v2) and in QEMU. On Linux
7.3.10, the whole test_bpf passes. On Linux 7.4, four more subtests of
jit_insns from the BPF selftests pass. I built it as a small standalone
program without its arena tests.

There is also a pending series from Lukas Stockner [1], which fixes other
bugs in the same file. With both, another five subtests pass. The two
series conflict in one hunk of its patch 6, in the code that patch 2 here
replaces. That hunk is not needed any more.

[1] https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/

Josef Schlehofer (4):
  powerpc32/bpf: Always extend the sign in BPF_MEMSX loads
  powerpc32/bpf: Fix division and modulo by an immediate power of two
  powerpc32/bpf: Clear the upper half in a skipped 64-bit BPF_PROBE_MEM
    load
  powerpc32/bpf: Add exception table entries for BPF_PROBE_MEMSX loads

 arch/powerpc/net/bpf_jit_comp32.c | 82 ++++++++++++++++++++-----------
 1 file changed, 52 insertions(+), 30 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)


