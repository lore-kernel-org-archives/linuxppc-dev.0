Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46967606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sat, 28 Nov 2026 18:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K08xXFiu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcJn62vDsz2xLg;
	Sun, 29 Nov 2026 05:32:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795890778;
	cv=none; b=UZZ6lv30TAwjzHXcQ51ZbH/lacg2ep3ldWB8bU2E8zxrzYa7CGyg5iqX9Pxs8WwgOZhwF6liY2UvKCfkRvYBlyyPgciLX3DivIe9q1/5iI/cY+OLe/41xjtmqjZGZdAscuzlCEJ6CRr3mAzvodaEbH3Y9gD++v/N29curVw+DOwearm/uQ0TB2ZfpyVv8QoOcmvC9EtnkX6m/mNRWcwMGIm/yFrhI7plZbk2e2+2sTcGjk7xZYi2s1/E4ZyxvXBzqVYDVH74+IECkELfQskyzbKBE/f7+EG6JSUvnfmGivMhrWQobeo+79iXMbQ106qyuEHhvVRjFVIRiFqPurghMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795890778; c=relaxed/relaxed;
	bh=FaKITxAsChNr2XlgpY3zlucxfhY/r+3HGq/HlfYEsjA=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=bnfdWkY/GQ65jWa2Acs937iVSRq70W3XPABGLchsXVb4527QS4pFNMRFO5en4zu6J7psyvqV4mTwFG/4UKmfbstY6lnrDSzgwL4S90HA+EO66Lex07MFn7AlNIhQlxMNVrN4Yllz4fg57Tt/10JA/JkX852iGV9kMPFdkLcgt/P6By/+9/m7ChZvQwCo2sEbJ5wIMyOBc5xailDneUh9Dw3dhpwCadfSC2JA8e7xYLxjoHOTAYiizwMhZFbfRPnGl1qzF0brcACP6pzsCXYvJDkIBMUUXIfFYmHKEOO4M6NZW2/pEIf21jnA/5NQjd29guvrtTJzhOU5cEjKr32iAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K08xXFiu; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K08xXFiu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcJn552Kzz2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 05:32:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CAD81440D7;
	Sat, 28 Nov 2026 18:32:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005951F000C1;
	Sat, 28 Nov 2026 18:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795890774;
	bh=FaKITxAsChNr2XlgpY3zlucxfhY/r+3HGq/HlfYEsjA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=K08xXFiuZp1sYCC/01ujIucMybQlHkiDCRop3bi2dbrxY6ApsoCapAX191Ubxwdjo
	 Mh3oyITHIjO40hMnbnjYAAgpjXcLqKi5HZeSm2QDjT4k4u2RRWFNT9OX9JcdJyRQng
	 HEHYZmAV6UL69/H1XDew7F6zXIHgoq2jEPUvjzlLmPfojKbEmJZ9hDTOnyo7BYelIz
	 SvygBGjLGAI8eYw95PH/4U5EFB8Kohrj4VNZpgei2PnLA4Lhn3yrirtmrUsRl9TkVU
	 N5Cw9fP/UFGQwHiQf3RwSGpKQthEcbtEiyDcmSIFnKKILRNsQQNwqJ3CfmSeiu7h4I
	 cZOYcWMdQM5uQ==
Message-ID: <d0ad1f7a-28b2-4c10-9c5e-57fe2df585ba@kernel.org>
Date: Sat, 28 Nov 2026 19:32:49 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] powerpc32/bpf: don't fold MOV into instructions that
 use dst_reg
To: Lukas Stockner <lukas@lukasstockner.de>,
 Hari Bathini <hbathini@linux.ibm.com>, bpf@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org
Cc: Naveen N Rao <naveen@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
References: <20261122194205.218543-1-lukas@lukasstockner.de>
 <20261122194205.218543-5-lukas@lukasstockner.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261122194205.218543-5-lukas@lukasstockner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 22/11/2026 à 20:42, Lukas Stockner a écrit :
> [Vous ne recevez pas souvent de courriers de lukas@lukasstockner.de. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> The PPC32 eBPF JIT folds MOVs followed by an ALU operation to the same
> destination into 3-operand PPC instructions by dropping the MOV and
> reusing its source as the second operand for the second instruction.
> 
> That is wrong when the second instruction also uses the destination
> register as its source, since the MOV that would have assigned it
> is dropped, so the folded instruction will end up using the previous
> content of the register.
> 
> For example, "r2 = r1; r2 += r2" gets folded to "r2 = r1 + r2", while
> the correct result would be 2 * r1.

You exemple is "r2 = r1; r2 = r2 + r2", it should become "r2 = r1 + r1".

I think you should do that instead:

diff --git a/arch/powerpc/net/bpf_jit_comp32.c 
b/arch/powerpc/net/bpf_jit_comp32.c
index bfdc50740da8..a2ec60f2f5da 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -355,6 +355,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 
*image, u32 *fimage, struct code
  		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
  			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
  			src2_reg_h = src2_reg - 1;
+			if (src_reg == dst_reg) {
+				src_reg = src2_reg;
+				src_reg_h = src2_reg_h;
+			}
  			ctx->idx = addrs[i - 1] / 4;
  		}


> 
> In particular, this also happens for zero-extension MOVs inserted by the
> verifier, where "r2 = r1; w2 = w2" becomes just "w2 = w2", so the actual
> assignment is skipped.

What is w2 ?

Are you talking about the zero extension added by commit 8ecf3c1dab1c 
("powerpc/bpf/32: Fix failing test_bpf tests") ? Maybe I missed 
something in that commit which was after commit 19daf0aef84f.

Or you are just talking about the /* special mov32 for zext */ ? This 
one is normally skipped by insn[i - 1].imm != 1

> 
> Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
> Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
> ---
>   arch/powerpc/net/bpf_jit_comp32.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
> index 7414e350d2d4..3ba50d6696a2 100644
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c
> @@ -367,7 +367,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
>                  if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
>                      (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
>                      BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
> -                   insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
> +                   insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
> +                   !(BPF_SRC(code) == BPF_X && insn[i].src_reg == insn[i].dst_reg)) {
>                          src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
>                          src2_reg_h = src2_reg - 1;
>                          ctx->idx = addrs[i - 1] / 4;

What about that instead:

diff --git a/arch/powerpc/net/bpf_jit_comp32.c 
b/arch/powerpc/net/bpf_jit_comp32.c
index bfdc50740da8..842498efa414 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -352,9 +352,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 
*image, u32 *fimage, struct code
  		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
  		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == 
BPF_ALU) &&
  		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
-		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
+		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
+		    !insn[i - 1].off) {
  			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
  			src2_reg_h = src2_reg - 1;
+			if (src_reg == dst_reg) {
+				src_reg = src2_reg;
+				src_reg_h = src2_reg_h;
+			}
  			ctx->idx = addrs[i - 1] / 4;
  		}



