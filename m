Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ED3606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 10:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUSvtLfz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdxjv5gjxz3cDf;
	Tue, 01 Dec 2026 21:20:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796120451;
	cv=none; b=cFgGEBH0meWQogK4pGD0SEYUpY2HLKrypupgZwZLMiMsLfcgU2d9AcSI+/5oXGq77IWX6HI9aHuB251kbYnbFkKmWDlyqjtA8XkGJFUb5aGlyqEchR2/TiPs2BZVC5L0tGXucz/2xIssr+IddjC2o5ZCsNBy1l8bQxSlrviL5tN9DuyuR/bkzOP4jM/OmUSUDmCojWLlZUuWPhXuuJi7qGAUYsoz3ykd4Ced4WFr8iOYwElSbAV9Wq7kWu+Tiatc92/TnXSB+Yy5o4wGcRVszQEPBBjQK7il8S8ZvHC2+jhlVi16iHOKQ2ftdFnXz2vAH2WhVH4h82JlsckfWo0w5A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796120451; c=relaxed/relaxed;
	bh=YzToTHgXqSTtGvFpeZieabWJRRGRa42FKF51rGD34kY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=ICF0zRJEFd5fMhsxFG3We+ppfL0siHGfeCH+i7KdmL3TkcnIc33WJKK1Srbwx66Qwz+069qx1K0Ip1uIrfLTb7NHhiRboJ/+1600utxT6l1FiPhV4u1ap/EjToRcXck6umLYxD5+GlXGKtDdd+q6Foiq/OusUnc3vucPdVS6zi/zu3a712U1iDinJff6IJlCaQQAYDUDVMsQ58VFH9g+9XfS9fwgIyK2d67muPmqSeh3plj09LQVlrXCtw/+yv8EkJwowvzsj9G0BctFNTpfZXtrGbURvNJ0l3nIaQALCwDZv8l33HSGz/w3E9b6ayxZrdPtNLUhtFdBT4rg02d2Tg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUSvtLfz; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUSvtLfz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdxjt4drbz3cC5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 21:20:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25281435D9;
	Tue,  1 Dec 2026 10:20:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DD71F0089C;
	Tue,  1 Dec 2026 10:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120447;
	bh=YzToTHgXqSTtGvFpeZieabWJRRGRa42FKF51rGD34kY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bUSvtLfzDEXS1JiZN7t3D6XT4rmQL13fpGJfain8WmC5ruW6UDzdIPRr5x3rfg5S+
	 NeMyDEGDkkAA1ywqVgHXGjIUiGYYzySRmGqZfpVmo8BmrcjC65ieBg5JVvMNV4ux6W
	 JqPl+v29UTV5/6jhqvy7JoK+xEX6jvIDTlxDLjeVNL3+p3gG9DzROCHeYCENEOTlzd
	 WH15HqnzbV5EGNiLZyxpyoWMY/4Cbo/0e1XnN8WLGvk7PeBX5uFBuLjOlCQTrwvowo
	 z66qrWskcOrHqmvdhlvz31b4IV2muAU5DywA1D4czGHiDX00FgsccRDGb3P1crPWg/
	 CRbwD3i2z2JpQ==
Message-ID: <210531b3-3c45-4bc2-ae94-585a455957bd@kernel.org>
Date: Tue, 1 Dec 2026 11:20:41 +0100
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
Subject: Re: [PATCH 1/2] powerpc/bpf: Support indirect calls to BPF
 subprograms
To: Shivani Nittor <shivani@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, hbathini@linux.ibm.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 shuah@kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261130070307.126765-1-shivani@linux.ibm.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261130070307.126765-1-shivani@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 30/11/2026 à 08:03, Shivani Nittor a écrit :
> The BPF callx instruction allows indirect calls to BPF subprograms
> through function pointers. Unlike direct calls, where the target
> subprogram is known at JIT compilation time, callx requires the
> target address to be obtained at runtime.
> 
> Add callx instruction support to the PowerPC BPF JIT for PPC64
> ELF ABI v2.
> 
> Implement handling of BPF_CALL | BPF_X instructions by loading
> the target register into the count register (CTR) using mtctr
> and invoking the target subprogram using bctrl. Move the return
> value from r3 into BPF_REG_0 after the call. Setting SEEN_FUNC
> ensures the Link Register (LR) is preserved by the prologue and
> epilogue.
> 
> Add bpf_jit_supports_callx() in bpf_jit_comp.c to indicate that
> CALLX is supported when CONFIG_PPC64_ELF_ABI_V2 is enabled.

Can you also add support for PPC32:

diff --git a/arch/powerpc/net/bpf_jit_comp.c 
b/arch/powerpc/net/bpf_jit_comp.c
index 233ea7472a15..c2bd925b21f0 100644
--- a/arch/powerpc/net/bpf_jit_comp.c
+++ b/arch/powerpc/net/bpf_jit_comp.c
@@ -566,7 +566,7 @@ bool bpf_jit_supports_subprog_tailcalls(void)

  bool bpf_jit_supports_callx(void)
  {
-	return IS_ENABLED(CONFIG_PPC64_ELF_ABI_V2);
+	return IS_ENABLED(CONFIG_PPC64_ELF_ABI_V2) || IS_ENABLED(CONFIG_PPC32);
  }

  bool bpf_jit_supports_timed_may_goto(void)
diff --git a/arch/powerpc/net/bpf_jit_comp32.c 
b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..2ec64a4e53e1 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1157,6 +1157,19 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 
*image, u32 *fimage, struct code
  			/* else fall through to the epilogue */
  			break;

+		/*
+		 * Indirect call to a BPF subprogram
+		 */
+		case BPF_JMP | BPF_CALL | BPF_X:
+			ctx->seen |= SEEN_FUNC;
+
+			EMIT(PPC_RAW_MTCTR(dst_reg));
+			EMIT(PPC_RAW_BCTRL());
+
+			EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_0) - 1, _R3));
+			EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_0), _R4));
+			break;
+
  		/*
  		 * Call kernel helper or bpf function
  		 */


> 
> Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
> ---
>   arch/powerpc/net/bpf_jit_comp.c   |  5 +++++
>   arch/powerpc/net/bpf_jit_comp64.c | 21 +++++++++++++++++++++
>   2 files changed, 26 insertions(+)
> 
> diff --git a/arch/powerpc/net/bpf_jit_comp.c b/arch/powerpc/net/bpf_jit_comp.c
> index ce2966c52ac5..42762dc24198 100644
> --- a/arch/powerpc/net/bpf_jit_comp.c
> +++ b/arch/powerpc/net/bpf_jit_comp.c
> @@ -564,6 +564,11 @@ bool bpf_jit_supports_subprog_tailcalls(void)
>   	return IS_ENABLED(CONFIG_PPC64);
>   }
>   
> +bool bpf_jit_supports_callx(void)
> +{
> +	return IS_ENABLED(CONFIG_PPC64_ELF_ABI_V2);
> +}
> +
>   bool bpf_jit_supports_timed_may_goto(void)
>   {
>   	return IS_ENABLED(CONFIG_PPC64);
> diff --git a/arch/powerpc/net/bpf_jit_comp64.c b/arch/powerpc/net/bpf_jit_comp64.c
> index c1e86fe0bd79..e5fda9cbb44b 100644
> --- a/arch/powerpc/net/bpf_jit_comp64.c
> +++ b/arch/powerpc/net/bpf_jit_comp64.c
> @@ -1745,6 +1745,27 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
>   			/* else fall through to the epilogue */
>   			break;
>   
> +		/*
> +		 * Indirect call to a BPF subprogram
> +		 * Supported only on PPC64 ELF ABI v2 (gated via
> +		 * bpf_jit_supports_callx()).
> +		 *
> +		 * Note: The verifier guarantees that the target is a JITed BPF
> +		 * subprog, whose prologue does not depend on r12 (the ELFv2
> +		 * global entry point convention): r2 is reloaded from
> +		 * paca->kernel_toc, or isn't used with PCREL. So the target
> +		 * only needs to be in CTR, and r12 need not be set up.
> +		 */
> +		case BPF_JMP | BPF_CALL | BPF_X:
> +			ctx->seen |= SEEN_FUNC;
> +
> +			EMIT(PPC_RAW_MTCTR(dst_reg));
> +			EMIT(PPC_RAW_BCTRL());
> +
> +			/* Move return value from r3 to BPF_REG_0 */
> +			EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_0), _R3));
> +			break;
> +
>   		/*
>   		 * Call kernel helper or bpf function
>   		 */


