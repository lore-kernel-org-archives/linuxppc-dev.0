Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F59606ADCB
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdA2H4mQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf7cT0mllz3dfM;
	Wed, 02 Dec 2026 04:46:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796147209;
	cv=none; b=FDkEGFn5eTh46+9EmpDJK6jsbp77lUcIlFPUH5sSuugWNZRetSehUj5INmmnSdiP+ihELod50l+vcpdI3um7Czy66o6ATgLx4306kDxhUmt4uH0u2kxRatD3orlPHgHkqB10Qe2nVn9lHsifNcSwQUH4E88JOgexc1IorUlVxK27cV5Dw6HIyNkkq9Kc3qeWjSfeq34K38nrzIu310xuBjbZR5ALP5G/X4rrTEen+KBFcq1Z7+412xBgHPx4MgBfcFxVU+ZO3fBcBaKg5CI3wJnUXwHiQv6h3ih5oA8TLfzDSNH1q4R/a6VsCB9BQPuCm2kO3FosMxNNZ9swA8YwtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796147209; c=relaxed/relaxed;
	bh=EyJZtjxAjDBfyBl/cbRCsfHzXUcbEHi1znkJcd/gOXg=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=j7+VWKmrHOR4WeyZM0qrwrpk6D+tPNEq1CY8TRoWOfGU0cd4TAimDmsuyiGx4QuujoU2LGI9DsWNDlkwNDxGFdtERqq+ItUj9z4sD/HoTGiiitPH4xEry9Cq4PzX8bUOkFDOzgYjQSDlvq1zju1LeQRJbneFnWndfUeeskPQpzIMck8aw67+lCRP1yHQmKQRW++ox5zWVi5NlRquxSlukTLQqnK6nNVGhIFBe20F/rcILtemXIoCLl3oY2Oq1lsSk3WOcio4EFmeGVq0A8sOxQ1dnrRRILhODqq9yf7sBsRFPq1JdwA09H1fe+PuPEja0PSHFl0p8rOsB/OIrAThdw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdA2H4mQ; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdA2H4mQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf7cS1FgHz3dd4
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 04:46:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB13B60154;
	Tue,  1 Dec 2026 17:46:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719AF1F0089C;
	Tue,  1 Dec 2026 17:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147205;
	bh=EyJZtjxAjDBfyBl/cbRCsfHzXUcbEHi1znkJcd/gOXg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=DdA2H4mQ9lxz+qfhwrkiLWazzkZgg5BONrYvtm9+E7udQTuiULN+xqAi6oik8RDq/
	 Ke8wwS7/66oDz/YYjPAnvEyHmIdikSoKA1x/iNV5cBnmIdJKftymmsg1pmtvyd5iOt
	 ewir9ZdlZR9Iu0mFz8fR3kCrWVKhnLEeCaSAffAWgNt7LGMrle3b8us+FTQ+Rxo3+A
	 +vyuz1/LFxyc44w3ZT5F0gDEGmgyWRYzGKCmmoL0IlePz8eVnm7ZpID4QNR1Z5T5Q9
	 Vk6RYx1fGqfBKKvvV26dTAkmj3YAQG7Bab4L1RgnU1mu27pB+MBleLbHM0c2AMKecI
	 Lp4YehOIZ6f4A==
Content-Type: multipart/mixed; boundary="===============2767553197117449277=="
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
Message-Id: <41ae344c1ca833ca6f09d79f00f0f65af9cf1477ef4363cba4df83592906af42@mail.kernel.org>
In-Reply-To: <20261201165313.413960-4-lukas@lukasstockner.de>
References: <20261201165313.413960-4-lukas@lukasstockner.de>
Subject: Re: [PATCH v2 3/7] powerpc32/bpf: mark all argument registers seen in function calls
From: bot+bpf-ci@kernel.org
To: lukas@lukasstockner.de,hbathini@linux.ibm.com,chleroy@kernel.org,naveen@kernel.org,bpf@vger.kernel.org,linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com,mpe@ellerman.id.au,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,lukas@lukasstockner.de,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 17:46:43 +0000 (UTC)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2767553197117449277==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> powerpc32/bpf: mark all argument registers seen in function calls

TL;DR: Commit message only: the first Fixes: tag (51c66ad849a7) looks wrong,
since the register remapping bug came from 40272035e1d0; should the tag be
replaced?

> powerpc32/bpf: mark all argument registers seen in function calls
>
> The JIT code tracks which registers are used and remaps based on that,
> but currently does not account for the fact that function calls implicitly
> use registers because the called function will treat them as arguments.
>
> Therefore, if a function merely passes through one of its arguments
> to another function call, it will incorrectly be considered unused and may
> be overwritten with another register's contents.
>
> In practice, this is unlikely to affect main programs as they only get
> one argument (the context, which they are very likely to touch somehow
> in addition to passing it on), so they'll have to touch other registers
> if they want to pass them as arguments. Subprograms, however, are much
> likelier to hit this.
>
> Similarly, tail calls pass R1 to the callee, so mark it used as well.
>
> Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
> Fixes: a8936569a07b ("powerpc/bpf: Always reallocate BPF_REG_5, BPF_REG_AX and TMP_REG when possible")
> Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>

Is the first Fixes: tag pointing at the right commit?

51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32") used a fixed
BPF-to-PPC register mapping with no register reallocation, so an unseen
argument register could not be overwritten by a remapped register.

The remapping that causes this problem, including the tail call case where
SEEN_FUNC is not set and the full reallocation applies, was introduced by:

  Fixes: 40272035e1d0 ("powerpc/bpf: Reallocate BPF registers to volatile registers when possible on PPC32")

The a8936569a07b tag looks correct, since it enabled reallocation of
BPF_REG_5, BPF_REG_AX and TMP_REG even when SEEN_FUNC is set.  Should the
51c66ad849a7 tag be replaced with 40272035e1d0?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46701268444
--===============2767553197117449277==--

