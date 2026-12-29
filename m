Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6AB606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 00:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TI+c7yOS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jytyS0S1Qz2yrC;
	Tue, 29 Dec 2026 11:15:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::535"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798503327;
	cv=none; b=YcY484Cgo3pyxdrvEaEwzgtCJFi8CYgQj95dJp7vkcZNglDBIPunQSCFrBR5jhRV8Q4Nvg1hBpQz2zVd3t/f5WTNo6doVbnz6dsrVrPxuddr8HKdgyvxe9Imlw2t/c200ZzyAJf8OA+JoBD5W+l1RBlUS0iZw9njdfN8p7FPDOko2KNHt3F4Q4lo95GYDVB45Kx6WehSop7S5SUlOFSjt7RfebNDw/yOsaLV/acYH/gBr9YQQ6w00VNx9oeCn5o9qYypU6Fluen0sDIW347XFysazKxmw76sg9hJFzX9dnJJ9Rhj/Z5KjZKhUl4DetRNJ7e9gX/McOLUYMv6XSuN7w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798503327; c=relaxed/relaxed;
	bh=OHdxPzKcvukEsxQilOpL7lBe2NgFe/FQGeJoagFds24=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=kifKcFm65cy1VP/E+zQ5nUxbsWL+miLpuJvrRSJZuC4gbG0CakQvJ2OlU3QRswliCy1sn+ZOLfkLLg9IoTiVe9FNH7JX7U3xrvE025Bu6HjAwas/rQAzwt47/+xp5EOgUrWqa7EYOkmfs4gQCzCERgo4kblBn+E4zjabpy7oGEPm5EqE/qxRLv3nH8Qoq13nnNRh7DWrUwm6EKU8DSfhUdLCjZ7yH1qssI3nldy+Db0b3I3yzwtKdYq5gD0sYtAFAT1V+tRsFmaAzNSGIlXR/AS5fm0+A2KggXT4SX7gIOHzjE6TnNTxBsy6ZHIscavDvqIZeQhbL6Js7yyj4BJx4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TI+c7yOS; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TI+c7yOS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com [IPv6:2a00:1450:4864:20::535])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jytyQ4tqzz2ylm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 11:15:25 +1100 (AEDT)
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so6061113a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 16:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503322; x=1799108122; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHdxPzKcvukEsxQilOpL7lBe2NgFe/FQGeJoagFds24=;
        b=TI+c7yOSnqis9kmKva7BqVRfET8XT9Zedl1DqG18rXTcZA9oKyZvUMzE/wlZRM7vxV
         WSIkH5WwGWbyw7yx6aGYsAiptUxoc18aAJE67MvtO/mK2W7IQ/UvX101yCItmilAd4VB
         RV+orRJqn2EHY3NwzkYyMyDTNHLVvAj4DxI/fon7+q29z8vxCQ4mbRFJkrm8L7Ic4ULj
         qgciXXUIWCYbH74sz51lGzLkmiCm44o2wN8em43PwQChSmPShlrxeqHilphUUFuIC5oh
         YzFzD6M5eLd9yCwPpgCm5lwrtdag4NdHDMA4kenPosLuBPpJONLcfxErxX9WAecRt1tF
         ucrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503322; x=1799108122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OHdxPzKcvukEsxQilOpL7lBe2NgFe/FQGeJoagFds24=;
        b=J32mNHWRoK/IjnBFQYWOPptb20N+/L3bMCie1X/wYnQT+g552XikwgnMxYoDJlkQjU
         pPLaGr9DwRweJwCSE7Tg721dU+hoSrP6mPq58p0wzTXsKVObnfyJXVTodOr1fW3bAm6H
         7bSzF0LKLuv5yE9G+4Hb7zv5m1H7xBiLrOtQeiIFw5arjPa2nq0xlNE6eQR6zaLngGFV
         XRtdZMyGC5mVzxX8EsYbGUUjbkd8y/wQG5MA6rBTaDhnirZhSE/GpqhgGj7MBaUam/gO
         G7/LnfnmkDzGeklPl2JVFSgGWLC+ixic7sJ330n6r+W6Jcy2sz8wJCk5+aM4Cv4z74Q7
         oLOA==
X-Gm-Message-State: AB4q+uHTr0vyjH9zlHoRQdH2G4AEanYXm1xeila4lpk8AO8kp4r6JOiE
	YONjcwKBAbyaMNYUOWnMkLPZThZA3PCgoTyUu0wWTkbp8HRIG9WY/VtF
X-Gm-Gg: AZFdTZeT+Z+SdvkPB3+WAHC2mxk2YvcAYdvFRmkXHso00okxXNh5o0xllICDB00dMiM
	gwUrJMFXnk9Ep2FMauftNCmPThmB2egMnzjQ/d3dY0avnlOwlO/PKUz5lnRDXXjXd5uvrqlvus4
	wQ+wp17nF10txn/ogEQcZcuqbQsOnEDyeTlsxDKU4WbP49YZTzyO5OTyvWGDqx9mqOEc4DMleCA
	pbVSye2zUYmMiBsXTAh2WZlE2GLi3qE2S8AzwvXFFrmJvAw0KmOXiMcj4XpgVSP731a+viombZz
	s95uUs+7CZV05Gqd1EXE1MDeEbKBw7wj58dgfiIm6FPSVBpi8kGdbkCU754ogu4Dsf0ZUW33HT4
	Tq6Dguoy/g5erUBou6Ryf/2wr3Yi2b4OcObROPeMBqI8VBMGabgWxhNKAwxUkHNrkgheGgPtzuh
	wiQ+KXuI/89V4nH8laYDysflEJeZWsZl7Ik2FATedPNdQK8aAO3WF3j1H7s5PGrDz/cyjzAogOX
	g4PHyC6A8TWENnYGnJA9jbLcHQFzyhBrhLaf4FIpXlhZmhJAHM1ObK8UP/q9N1HpqHlMh4nMAh+
	vzgTW5TlAanNlYpR6/d6EtAu7yQX8oXwv3Zq34IOo3fzvQcz2c3mXa754qBc9J5jBV3Ih2Dww2I
	xkE9tlUKdNqDIWucjrKjcgR0i9NJZwwF0108HWakyNmfjtCfn6bHbG5JbQ6WgDGxodvEeIS1Iyl
	hoUEabIE5Nadn2eXlLOJ5HY24oXPvzLWWeL4yid6x+
X-Received: by 2002:a05:6402:501e:b0:6d6:a9fb:d5d7 with SMTP id 4fb4d7f45d1cf-6d6a9fbdc3amr6479312a12.23.1798503322546;
        Mon, 28 Dec 2026 16:15:22 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm4989121a12.2.2026.12.28.16.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:15:22 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf v3 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 03:14:58 +0300
Message-Id: <20261229001500.742424-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228230655.733979-1-utkuerol71@gmail.com>
References: <20261228230655.733979-1-utkuerol71@gmail.com>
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

This series fixes two cases where the powerpc32 BPF JIT computes a
different result than the interpreter.

Patch 1 removes the merging of a register MOV with the ALU instruction
that follows it. The merge misses several conditions, one of them being
that the ALU instruction can be a jump target. The register then holds a
different value than the one the verifier tracks, so this is the more
serious of the two.

Patch 2 masks the count of 32-bit shifts by register as RFC 9669
requires. It is the powerpc32 counterpart of the powerpc64 fix:

  https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/

The patches are independent of each other and of the powerpc64 fix.

Both problems were found and fixed with the assistance of an AI coding
tool (Claude Code). The patches were tested under QEMU and, by Josef
Schlehofer, on real powerpc32 hardware (P2020, e500v2). Reproducers are
available to maintainers on request.

Changes in v3:
 - Both patches: add Josef Schlehofer's Tested-by (real powerpc32
   hardware, P2020/e500v2).
 - Patch 1: note the real-world impact Josef reported (the OpenWrt unetd
   MSS-clamping program becomes a no-op and tcp_in_udp_tc writes wrong
   checksums) and that the fold also miscompiles classic BPF, which never
   gets a verifier env (bpf_convert_filter() emits BPF_MOV64_REG for
   BPF_MISC | BPF_TXA, reachable unprivileged via SO_ATTACH_FILTER and
   seccomp).

Changes in v2:
 - Patch 1: drop the changelog sentence claiming the merge could be
   re-added with the three listed conditions. As the automated CI review
   noted, those conditions are necessary but not sufficient: some
   emission sequences (ALU64 BPF_MUL by a power of two, 16-bit BPF_END)
   read dst_reg directly, so the merge was wrong for them even when all
   three held. No code change; the patch removes the merge entirely.
 - Patch 2: unchanged. It is kept in the series only because it applies
   on top of patch 1; there is nothing new to review in its diff.

v2: https://lore.kernel.org/bpf/20261228230655.733979-1-utkuerol71@gmail.com/
v1: https://lore.kernel.org/bpf/20261228221547.711994-1-utkuerol71@gmail.com/

Utku Erol (2):
  bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
  bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32

 arch/powerpc/net/bpf_jit_comp32.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

-- 
2.34.1


