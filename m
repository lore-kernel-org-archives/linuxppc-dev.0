Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85665606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g3KF+qmv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf5MZ4y4Rz3dVq;
	Wed, 02 Dec 2026 03:05:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796141130;
	cv=none; b=TmUq5fdzsL9dWjHvEX/FAZ4fiAv8JoNYxaHnr8Cp7bVRcMQMxhkjt0mxjvJ0vnvNFmHlTE6JlPexQkcS9osTKzd3YgkOqRph4q/46Rodj+0R0KOQ/taqJAJiTVNKB2YXE+Ruc4z1/HTiX5FsxYXuT+8E2oc21kZnlrEyHK2z1vrAIUevnoe4ZjugeJE47AfnKKtyPOvw0RioUOH3aIklBmZZU1L7mzmaDdNXkRTvq2giDWoh8BuLmLyd36J0ljw8HfYqrapwIWkSm9k+Ur8wmtapfkFjE5CJ2e6pzZnFryRUdX4vJmIgr+POtVUnGtVOn4IlaYuTVFWMHV6p/G4Apg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796141130; c=relaxed/relaxed;
	bh=zAVRT55nik5NprNX8KkdQOoowvqWgiJUqnN8FDBXnQQ=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=lGRhp6MXqPATlQS0T77g1I4UmDPIaGtdfwguexvwdm+crj90GPF18g2KY+YpBX48wkRpCH+KPBRr5yeITpz6deqoTjd3YGvE4KM7Y/7y8fcfaWEZAcMgGCloYBh1T/0w66WgKrftw+LkpGg9I+xXsawtgphydF294k0ekmkSOyyHk8WxJly2MK+KSmRAYjXPVAiGNQnjwmos9DFK+5deHUTXtp2mi4niNbE5/mFn7FW0ipyP1LiXzN+P0P2hGkof8BBIf3irfMzIXciwWVMcMcn9mVjMebJVmVDu1Lc0YFOrPIunsWby+bno7/NKdbF0in0PCce9Pe6LFXQbElK5Ow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g3KF+qmv; dkim-atps=neutral; spf=temperror (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g3KF+qmv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=temperror (SPF Temporary Error: DNS Timeout) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com [IPv6:2a00:1450:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf5MX2pZcz3dTL
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:05:06 +1100 (AEDT)
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1925036f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796141102; x=1796745902; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zAVRT55nik5NprNX8KkdQOoowvqWgiJUqnN8FDBXnQQ=;
        b=g3KF+qmv4R3qBrAR7hsGdZiaWfjnG++19dXQ75Qu3OLq8Vwgkb22ClGstgxRXUOIp0
         IYg0zytdKiiEdsvfn4bqfqri9POec5TR00WaHYd5n7j6xkxrd+JLgkH6A80jLrVfvxDM
         1sk85WSM44oBO3ny//KjaEmrLeg9BMQqgBtWQ0QL8qMMEymo1r3KOyKEtJg4X00MrtTa
         71UF6+aaMZSBgnCnHfgZdhoKVNXXr4gOBBMotrDK15GDRESnbvUuP5ETOIRknRxAW/nf
         JipNoImogaUkKyI7X/W+vyW03KobnZcF5NGPEqK/Xv52kvF4Xyzx7CROH6xKf3FDQ+qb
         B6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141102; x=1796745902;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zAVRT55nik5NprNX8KkdQOoowvqWgiJUqnN8FDBXnQQ=;
        b=UyVjcOsKSgOoNCabhVnhkR1aMa47yD+A8flbcqD53jwJCJnHZWaEhyUC7Y9DY+VMZR
         8DmrPfuRUr/eqx5yD0K2jGX+lsZFlsRMZA4mZiCCkG/jjUGVhtUGUst0y/o4qicgfBbi
         zgloZCv6m5iy3mlAdO6buogLLnL4QFG9ChxXXTutTBRxdx8TC75TeOIyHEw26YbmpqIs
         JRtYV1UrV9kAGtwgAhtFvj389DrahLBEFunSjB0bG9AX/q+SZbr9jk4A7F11z+vjAe4Y
         Jz+QL3mgKJz9GEf5TjKjEfPkZn3381bYj06c3TV6kZ/tdkU4crvvhw63Ut7V3So6cUii
         h5QQ==
X-Forwarded-Encrypted: i=1; AL+hErEP4dHkcZgMP9OxKaO5KdI8XFGMJFdWcmLP+maG9T5wPb1+nNtSZXAabJqqHeZLYtWN2YE8ggEyKuqC4IY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+Iy1uPXloQy9x0w2RjilSzoIg54zGKbynhf1MjBPrVUp1iav9R
	vCM13h/HqSAt+tXEUxYqVI2sP6DPlzdAuJYL2ZYriCjHSKz1/qI1sZ/LfJM07zpFP7Q=
X-Gm-Gg: AZFdTZfY5TyY4S0yds2v/2VFw2DBaoEASoXSMum1L90/mjIRY/+ZUriAEaVwt12ej0O
	VoKMrHgGhW6qvp5ymbLamp5estwWVMPufdQDp/5v8O7WcjYmt8elIKx3GxB4J9GWxxWxdvJ2uhI
	DGHRFKKy2lJ0r2uIFGZZfUar/Yxaf73B+2Ey4x0cL0MqhARYXFYrkO6MPtXH9maPMQt7aaeEHKy
	mOvPoBxHA2MOb/lCX6NcqBRSws5E6Lsa/YgkqTNrH6xXa21jIEkou3zI4zmE3Psfi3sdO1O3ymt
	5NT7TzQgv2vMcAWF90A7T5NrdDwwofFjkZxUkPCqArFSv7/wu0dnIcZooep2+RL3/y6eTIchrpP
	OI+bPpj095HIN0d1S3/1ry59yW1I5IZuOr5siiAklrHBgQdQs81nVaY6UDQxXm1umdE3TI+5cao
	WNgxVMGDgQClzhhwar0bZyFzJ/wuXbQF3AEkgUdfkH/Yn3VDcuvUF+mYCPZqhqFIaRhn/zXSPvo
	uKD3lIb26xwRVBnUQ/sW9kDts0H28bAWbjBWolfZWWTgYdn80gjUz6GC5a5+anjNgzBOpgNnuiv
	NhnCvSTyxCt07IJKN9/fwCfovLNCiqMOVR+N4G+RIlUFNRgDvsQ4biEc4Jt48VDnvyDr5irbN+F
	sZ/kgYmAtMqJiWFrbzg4FBI2agoR6ccxdunXrqyaTpsy8TvY/UJeeG8isOs9lLfc=
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4aa545e244fmr99816461f8f.7.1796141102295;
        Tue, 01 Dec 2026 08:05:02 -0800 (PST)
Received: from ?IPV6:2003:fe:ff05:c900:ea9c:25ff:fe6d:4397? (p200300feff05c900ea9c25fffe6d4397.dip0.t-ipconnect.de. [2003:fe:ff05:c900:ea9c:25ff:fe6d:4397])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm60412749f8f.46.2026.12.01.08.05.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:05:01 -0800 (PST)
Message-ID: <3585827c-eb4b-49ed-9a5f-317586d227aa@lukasstockner.de>
Date: Tue, 1 Dec 2026 17:05:01 +0100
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
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Hari Bathini <hbathini@linux.ibm.com>, bpf@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org
Cc: Naveen N Rao <naveen@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
References: <20261122194205.218543-1-lukas@lukasstockner.de>
 <20261122194205.218543-5-lukas@lukasstockner.de>
 <d0ad1f7a-28b2-4c10-9c5e-57fe2df585ba@kernel.org>
Content-Language: en-US
From: Lukas Stockner <lukas@lukasstockner.de>
In-Reply-To: <d0ad1f7a-28b2-4c10-9c5e-57fe2df585ba@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/28/26 7:32 PM, Christophe Leroy (CS GROUP) wrote:
> 
> I think you should do that instead:
> 
> diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
> index bfdc50740da8..a2ec60f2f5da 100644
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c
> @@ -355,6 +355,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
>              insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
>              src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
>              src2_reg_h = src2_reg - 1;
> +            if (src_reg == dst_reg) {
> +                src_reg = src2_reg;
> +                src_reg_h = src2_reg_h;
> +            }
>              ctx->idx = addrs[i - 1] / 4;
>          }

Good point, that's actually all it takes to handle this correctly (assuming everything else
correctly handles src_reg2 etc, more on that below).

>>
>> In particular, this also happens for zero-extension MOVs inserted by the
>> verifier, where "r2 = r1; w2 = w2" becomes just "w2 = w2", so the actual
>> assignment is skipped.
> 
> What is w2 ?
> 
> Are you talking about the zero extension added by commit 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests") ? Maybe I missed something in that commit which was after commit 19daf0aef84f.
> 
> Or you are just talking about the /* special mov32 for zext */ ? This one is normally skipped by insn[i - 1].imm != 1
w2 here is notation for the lower half of r2, so "w2 = w2" is supposed to be the special zext mov32, yes.
insn[i - 1].imm != 1 only checks the first instruction (always mov), the case that crashed for us
was a regular mov (imm == 0) followed by a zext mov32.

> 
> What about that instead:
> 
> diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
> index bfdc50740da8..842498efa414 100644
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c
> @@ -352,9 +352,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
>          if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
>              (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
>              BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
> -            insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
> +            insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
> +            !insn[i - 1].off) {
>              src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
>              src2_reg_h = src2_reg - 1;
> +            if (src_reg == dst_reg) {
> +                src_reg = src2_reg;
> +                src_reg_h = src2_reg_h;
> +            }
>              ctx->idx = addrs[i - 1] / 4;
>          }

Looks good, but it also needs a bunch of extra fixes because some of the code below
doesn't use src2_reg correctly. For the zext mov32 case, it only zeroes dst_reg_h,
so if dst_reg != src2_reg due to folding, the actual move is dropped).

The review bot above also flagged more cases (and a jump corner case), so I'll
follow up with a v2 series that has all these fixes.

Thanks for the review!

