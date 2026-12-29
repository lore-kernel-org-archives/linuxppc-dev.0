Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433C2606A684
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 00:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/6+fQbG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jytzJ73Q1z30C6;
	Tue, 29 Dec 2026 11:16:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::536"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798503372;
	cv=none; b=VPpIcCleW82j7X6R4NoPW9UgHkoIjrGexpTIo6ubgDKLSNFNCzrQXdABjJoqAY+UtTnJ4ThYbJQxhCU/Lec43rk6g+PRpO+r+3c0yEjPBRFJ9PeI5zG3V5+Qji7mq/kZRyIJZf9O6WqxdQUxDHdO/kXsfSsTJy/xW394WpDnbKXmUQGzW1xO7wdjFH/0rdv1kf6OWp9y4hVvv0xbh3qGYe5P8KcD87egsk7CTyWmMVeUBS/J+b4t5u1wMM7Le5sth1L4f+5JjQGfDdr1g5MVZVwppyYXlKd8xVWK93x6FrifSnCHycuafg35lyejJCVlZR4cyVy3aeJvc6vmmKRZbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798503372; c=relaxed/relaxed;
	bh=wwLIL7hwE6H00t0rWiPW+6KI4c9CwoJagNXA9O1W7dg=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=fwaY72uXaYYr7BSHC8HIpZaNQImbiSH+zoc4xAkClwOR79KT98IZhNqq1CPdh0Y6R4pQYgs/Mv4nsStZAo8nRDxFSve1wl/SRauX+lUvMBRCbCzwCQNPlAk2WJW/aOk3nNDvq27HlXI3XRLotIJU4Boy6UVyYkjvnPv/rOTvxqJCe1fUmo/OYpLXGjFYvONKkmUlMHpAHJUMPgVvt2+FbR35uPFUrm8VJ/q8qtsZ+cFbsqwtEiwgp6UJcloZU9a/+7xQOjnZK69USoG+g2xaXfDGgU+YKpjdVPTwnl2uw9Up3iy2AjmmhNIxoYQ4HDWw2kdf26UIWe7L7BsAmNSXhw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/6+fQbG; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/6+fQbG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com [IPv6:2a00:1450:4864:20::536])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jytzJ0mcxz2yrC
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 11:16:12 +1100 (AEDT)
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so7613287a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 16:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503369; x=1799108169; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwLIL7hwE6H00t0rWiPW+6KI4c9CwoJagNXA9O1W7dg=;
        b=l/6+fQbGmr29QBLgfWPXXKOmzwWZmLzD5vEC4JiFtTOL74xP7HiUC5vClUIq98sQwE
         hg5NA/VPVyDgz8K2haKoV/PdeuPpniUE4VLrvFWs8T99ad0ul8RtUQagBVoN+x6blubF
         Xfg7lrxc31O6QBKddElvBnxHixzdwfcCfjmoNUfL1Jxx0h38eyxdER27MrZnuPRVAlqE
         1h08CCeIt4EeyVHXf/PeDC806jz8c9bAlbIDs/J1vkDYihBPFRlE6LRBiBBgtXnKnE8E
         NhlMwFFLC/O338KMoylzcJ2GJ6sPioGhlpTYcsSZsR77UOASm16rngcqkJH+GO4Cyoff
         3sAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503369; x=1799108169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwLIL7hwE6H00t0rWiPW+6KI4c9CwoJagNXA9O1W7dg=;
        b=TMmdfGxTKaol61L25ez6B1w+B2un+fLITCtFs1IoIBoQpblMmzyRxVQzxdpeEbuTvq
         nm5g1Rc2e5uT634Cq1R2hlQ1/69iTFgmvC2RicrQUjyCMzRccvQiFNm3/GcpX05IX4T0
         RpfYq6JI0hmdXY6N+KsS9KW6k+pzI6d7r+p/Ebm73frVbjt0/WdwNiCGz2J/3fwEV9Bq
         d6bwFwj08TCoQQeGw/GI5dZ+VeGHTjHmt0bH9JXEI2L9eEn9LIIY4k3AqrEvhbRh3AbG
         kGsvjUfdjrEgPeHn+ed/CQkzY6hb2a4c3kZZYGJ0b0FjgwnbtyKiOi8i279zK0C8KDuv
         t4NQ==
X-Gm-Message-State: AB4q+uFtN6trRVoBIXQqWCtt6NvkE2XCEJzAVghhnkleWncqaCSoGs9T
	JOAtkbFE19oPJ48PFnkkMikILbMNzcywy41K2/bu79B0EFEgXgrKrzbV
X-Gm-Gg: AZFdTZcfQ5RJ2iTiCzb3kWFVSwd8MtFIy7NXUU9zvL4Lo+qolEwr4CpbJ3N2FhnpVPn
	OYRQFZmdCkromiq7Qmy+LwO4dJveIgffSRj2cCBfDNqkjwyw5UBnUqZL7gwTVSeCQegV5RRR8V0
	gy5fc4Wt/Z30Hq9KXFTRBEILFL3sjkEL6yw+1TUsDSpIGhAe8bbdC0OumAHHwjZsCTn4UTLlc/B
	UDphLyGzGFuwrGjsZNUDYs0WH7Ep7Kum7SRV0d+k/7S8QJESUxiIFKqeAVUU9K5WiPlfqYwq/FI
	tIO7PAL1KWUxFRUDlU6GgTIdpAKFZDbvtUY0AkgPSPMcdewu0zMggRkkKBkeneDROAYgH3qY/29
	jSCDePPK5hMzcdus/79nE/+9UfzaAXnNVe3kEYOzwHQzlcOIslZ+OWUD/ELZCm4i3d/1rRGI4ro
	Ly7yQfs9d3pMnT3nlIpFtTMcu72dImEsuay9W9uTNI0kCzI/2o2vPnxFUye32Lzc+1M9nA3rnFe
	Do1BF1GNiuZfq9OuUr8O80oShHQbkD4iiRhKWWgoGQbllU/t21pLVxv8n/hV19Fu/PV+vz+M9Y/
	BaC2D0MKpy3vSUW7cqlogvjr4vGH8ToipF2oHy92r6gNgVg5/Jy4uZj/Jd8wWwXLcTZXG5R37G6
	6IcCFnTb7ZziTTTQzmCrkJ4pyw1DYyNwzf3HAYQxHS29wvuiOYUOQfJvcm4VIk28gSTjRrdrUcq
	iXEXht0Mc8ukIjjQaV8vBPgOPaComG3+sTRYnE65Xw
X-Received: by 2002:a05:6402:4286:b0:6d2:3db4:1319 with SMTP id 4fb4d7f45d1cf-6d2ffabd16cmr10741323a12.22.1798503368357;
        Mon, 28 Dec 2026 16:16:08 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm4989121a12.2.2026.12.28.16.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:07 -0800 (PST)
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
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org,
	Josef Schlehofer <pepe.schlehofer@gmail.com>
Subject: [PATCH bpf v3 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
Date: Tue, 29 Dec 2026 03:14:59 +0300
Message-Id: <20261229001500.742424-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229001500.742424-1-utkuerol71@gmail.com>
References: <20261228230655.733979-1-utkuerol71@gmail.com>
 <20261229001500.742424-1-utkuerol71@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an ALU instruction follows a register MOV to the same destination,
the powerpc32 JIT drops the MOV and lets the ALU instruction read the
source of the MOV directly. The check for this only looks at the opcodes
and the destination registers, so it also merges when that changes the
result. For the merge to be correct, all of these would have to hold:

 - insn[i] is not a jump target. Otherwise a branch that skips the MOV
   lands on the merged instruction and still uses the source of the MOV
   instead of the current value of the destination.

 - The source register of insn[i], if it has one, is not its destination
   register. Otherwise it is read as an operand while it still holds the
   value from before the dropped MOV.

 - The MOV is not sign extending (insn[i - 1].off == 0). Otherwise the
   sign extension is lost.

None of them is checked. The result then differs from the interpreter
and from the value the verifier tracks for the register, so bounds
established by the verifier may not hold at run time. The first case
does not need unusual code, a conditional assignment followed by
arithmetic on the same variable is enough.

This breaks real programs. The verifier often emits a zero extension
(w0 = w0) after a 32-bit register move, which is the second case: the
JIT drops the move and the ALU instruction reads the stale destination.
On a P2020 (e500v2) this makes the OpenWrt unetd BPF program that lowers
the TCP MSS a no-op and makes tcp_in_udp_tc write wrong checksums.

The fold also miscompiles classic BPF, which never gets a verifier env:
bpf_convert_filter() turns BPF_MISC | BPF_TXA into BPF_MOV64_REG, so a
socket filter (SO_ATTACH_FILTER) or a seccomp program, both unprivileged,
can hit the same fold.

Remove the merge. This costs a register move in the cases where it was
correct, but the JIT does not track jump targets, so keeping it would
need new code that is harder to backport. src2_reg is now always dst_reg,
it is left in place to keep the fix small.

This was found and fixed with the assistance of an AI coding tool
(Claude Code) while working on the shift fix in the next patch. Tested
under qemu-system-ppc (mac99, G4) with pmac32_defconfig, BPF_JIT=y and
BPF_JIT_ALWAYS_ON=n, comparing the JIT with the interpreter on 12 small
programs that cover the three cases. Over three boots each, 10 differed
before and none after. A reproducer is available to maintainers on
request.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Cc: stable@vger.kernel.org
Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..86adafddc372 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -331,7 +331,6 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 
 	for (i = 0; i < flen; i++) {
 		u32 code = insn[i].code;
-		u32 prevcode = i ? insn[i - 1].code : 0;
 		u32 dst_reg = bpf_to_ppc(insn[i].dst_reg);
 		u32 dst_reg_h = dst_reg - 1;
 		u32 src_reg = bpf_to_ppc(insn[i].src_reg);
@@ -349,15 +348,6 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		u32 true_cond;
 		u32 tmp_idx;
 
-		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
-		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
-		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
-		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
-			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
-			src2_reg_h = src2_reg - 1;
-			ctx->idx = addrs[i - 1] / 4;
-		}
-
 		/*
 		 * addrs[] maps a BPF bytecode address into a real offset from
 		 * the start of the body code.
-- 
2.34.1


