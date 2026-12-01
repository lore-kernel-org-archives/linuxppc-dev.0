Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0D8606A32F
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 10:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SB/UXTHA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdxvW2vgpz3cSS;
	Tue, 01 Dec 2026 21:29:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796120951;
	cv=none; b=VnbI0axmM+skEObx8C3s1/ICZN7wAxGYf8VH4f9d9GektYPi9oUUtyMEmzvGiOyX66XeGZvFfCkMbKjkV5HWrqoBB6krjqY7N6HoJyPDfVTnDjqlmasN8vqlR69E/3cdIHT2J582x0kP5a5QC+/MOtqkK2fEA3opFRkIpKZzV1PoHLk88a1My3YDrHaBATx1gYRSSWVeElR/R6nu7JbYsoyiRx79Dlt0Y6KWaN1NS/jlipmH6bHfrRfJqbK1hdzerN4iI8ibn+t/fnF/fsrSALZnnKBRZmyRWbRs1ITAw7nCgRDuWU4VjlkRQ46dR9LQvNuj9jXkCRQoMCdBosPyKA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796120951; c=relaxed/relaxed;
	bh=7ElPXH0mt2w+9chTTQZ0Yo/OXxZRdwjdAac6IWZZVL8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=QL1itOZF3nT/91kWWAmGJvY2vxf4lzUlnSpzpjnsW2LRiMvOifLQZQX1JsMNX++n6CzkGy2aPW5Pg3s5YUZJh8XrabWyTpHZL/NeX1hAEDJeIjFlGSraXtSlZyBrWQJseoNiPcbTVamUrSfbboQurZADWHkEgVvpRw9aL6Z95cdc6r6hYMcLGkcig6f2n9HxztbSFsPXWDN9x6DNUK/RzuMLu79qgfYym4fk+Hu7nvkuk/qEhaUkFexv/+zHs28v0RBF7EJaw/QiO42o3Ll9i9s4V7oWGRR3Ocg2zdG4yUvaT4QtFDinZzRl5KTPs02YdIzNsiQEkzMDGBNjLx+fZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SB/UXTHA; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SB/UXTHA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdxvT6gWJz3cSP
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 21:29:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 218EB609D3;
	Tue,  1 Dec 2026 10:29:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F861F000C1;
	Tue,  1 Dec 2026 10:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120946;
	bh=7ElPXH0mt2w+9chTTQZ0Yo/OXxZRdwjdAac6IWZZVL8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SB/UXTHA5uU3jTfTTaFd7bItmwYHSIGxXE7HCLI1EdCSNUoMA5Ygqn4SmsxJZ/Nif
	 nuU896fALhj1YRSlAFAMu+d6qNDWNQD0GFqhqhyYPSkaTE1crpC2PskC4mC9Yx8GOB
	 E/4at2yEVZGI6cYHjMQ8WwQkhFShj4tNzBTFV/WjaJKFAaYAn3a5cRkIvX9flkIii9
	 yy4ndHDCL2e0XVTlU6hPTl509S5yqBl9llc0A2Ppj5sp18DEBwujo4fOK7sHQjfBCv
	 olLdwPKiuTPocCrZOYDwfTs8IKrgHxkiZV6/7qqKRSlt13j1j9KzWfeOiafKK6xSMw
	 jvdRlLqsmZkGw==
Message-ID: <45f32b99-e7ca-4cb6-bd43-677f1ab6c225@kernel.org>
Date: Tue, 1 Dec 2026 11:29:01 +0100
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
Subject: Re: [PATCH 2/2] selftests/bpf: Add callx tests for PPC64
To: Shivani Nittor <shivani@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, hbathini@linux.ibm.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 shuah@kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261130070307.126765-1-shivani@linux.ibm.com>
 <20261130070307.126765-2-shivani@linux.ibm.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261130070307.126765-2-shivani@linux.ibm.com>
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
> Extend the existing BPF CALLX selftests to support PPC64.
> 
> Enable the callx_func_ptr_map and callx_rodata_lskel tests for PPC64
> by adding a PPC64 ELF ABI v2 condition to their architecture checks.
> The gate uses (defined(__powerpc64__) && defined(_CALL_ELF) &&
> _CALL_ELF == 2) to ensure tests run only on ELF ABI v2 builds,
> where JIT CALLX support is enabled, and skip cleanly on ELF ABI v1
> builds.

But this check ensures only that the application is built with ELF ABI 
v2, not that kernel was built with ELF ABI v2.

> 
> Also enable verifier_callx and verifier_callx_rodata for the PPC64
> BPF target by adding __TARGET_ARCH_powerpc to their architecture
> checks. This allows the verifier tests to exercise indirect calls
> through function pointers, including pointers stored in read-only
> data, for the PPC64 BPF target.
> 
> Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
> ---
>   tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c | 3 ++-
>   tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c | 3 ++-
>   tools/testing/selftests/bpf/progs/verifier_callx.c          | 3 ++-
>   tools/testing/selftests/bpf/progs/verifier_callx_rodata.c   | 3 ++-
>   4 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c b/tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c
> index cc63b84e4d94..ddb488708b94 100644
> --- a/tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c
> +++ b/tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c
> @@ -9,7 +9,8 @@
>   #include <bpf/btf.h>
>   
>   #if defined(__x86_64__) || defined(__aarch64__) || \
> -    (defined(__riscv) && __riscv_xlen == 64)
> +    (defined(__riscv) && __riscv_xlen == 64) || \
> +    (defined(__powerpc64__) && defined(_CALL_ELF) && _CALL_ELF == 2)
>   
>   #define CALLEE_INSN	6
>   #define DATA		0x1234
> diff --git a/tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c b/tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c
> index f6ef67c3141e..80f029f358e1 100644
> --- a/tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c
> +++ b/tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c
> @@ -4,7 +4,8 @@
>   #include "callx_rodata.lskel.h"
>   
>   #if defined(__x86_64__) || defined(__aarch64__) || \
> -    (defined(__riscv) && __riscv_xlen == 64)
> +    (defined(__riscv) && __riscv_xlen == 64) || \
> +    (defined(__powerpc64__) && defined(_CALL_ELF) && _CALL_ELF == 2)
>   
>   static void run(int prog_fd, int expected, const char *name)
>   {
> diff --git a/tools/testing/selftests/bpf/progs/verifier_callx.c b/tools/testing/selftests/bpf/progs/verifier_callx.c
> index a12bc421e75c..b99eab7b3725 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_callx.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_callx.c
> @@ -8,7 +8,8 @@
>   
>   /* gcc doesn't support indirect calls */
>   #if defined(__clang__) && (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
> -    (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64))
> +    (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
> +    defined(__TARGET_ARCH_powerpc))
>   
>   #define CALLX_INSN(DST, SRC, OFF, IMM) \
>   	BPF_RAW_INSN(BPF_JMP | BPF_CALL | BPF_X, DST, SRC, OFF, IMM)
> diff --git a/tools/testing/selftests/bpf/progs/verifier_callx_rodata.c b/tools/testing/selftests/bpf/progs/verifier_callx_rodata.c
> index 6cf58ca9ac5b..56be21e7bbcd 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_callx_rodata.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_callx_rodata.c
> @@ -8,7 +8,8 @@
>   
>   /* gcc doesn't support indirect calls */
>   #if defined(__clang__) && (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
> -    (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64))
> +    (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
> +    defined(__TARGET_ARCH_powerpc))
>   
>   /*
>    * Read-only data with pointers to functions, where the compiler puts tables


