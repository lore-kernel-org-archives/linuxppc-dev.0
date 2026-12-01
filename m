Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B904606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 21:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIEkPE1v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfDzs5ZBzz3fQb;
	Wed, 02 Dec 2026 08:48:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796161737;
	cv=none; b=SzZUuAG+QeA/DlQE9Go7LWSQ4qaGoKnVg1LEIELBn8k9rWoTJjV0CQhmPkhduaudUMnip+52/Z/6IWNHRiPvxBb1ljNdedGiRsHhK6y2AP/li5X9EGrkF2dW6wpj+r5uSsGr5c5mIFkQ7yjG6rYtg91Jss1YPs6XHthVhOXcNkYXQmIovwZakqPucac4xhgDaYkTWOXbSmu9UstXQ0a2RRfk0GdW4VLa4wSKjxwilIXlZCT2XpkCP6wv+OX1CndKLIUHe2tpoEFHUqKNjMQzSzJhFxBZeFpvkcOXBik8r4Rp56OhwYCydUk+8jOhS1+sf8Ul3Q1nqzudiCVWFTOh9w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796161737; c=relaxed/relaxed;
	bh=tmH60Fyb9fscUCSflJKG9znLW42gnpsj+2jdIsoKi6E=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=c/W96it8WebHIrW76ytEYwGiz2zLuyrOYjNjv8t+kenJAHjerjLs6wqMbICfmZC05aFBT1TM9uyMkyCZclLaDji/Z/MP291tdQuSGKIOkjCyVkmCKXJwH0IQ19bDdZbzGQuE54x1tNT3NpZHGfTPPV5la4euTVK39UcjUelbP1s9Yld7Du/w5uk2jm3P3566kKkf+cOLbbkoixvROFK/lP/NNT4/73M3/7JgR6zgA3loqZsmGoVwauwjg9Ydc09QkMFtqXI38hBvZ5DoHaMsbBZIegmmPKqr4BPkIR5ukDbg3kfdrzS0IOygZatXxTXmbI1zGDjiQXApxf7DtuYjUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIEkPE1v; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIEkPE1v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfDzs0Pswz3fJq
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:48:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8167240445;
	Tue,  1 Dec 2026 21:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2181C1F00898;
	Tue,  1 Dec 2026 21:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161735;
	bh=tmH60Fyb9fscUCSflJKG9znLW42gnpsj+2jdIsoKi6E=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LIEkPE1vGgjBb2ex7S7h25fdqzUHwiR4e53EIDbJ7OFYRwmQTW4qpQm0MvkxJSnHd
	 eRvXu1g2OsKu6LlOUg+EAGg/H5WPlwNzFkHuo2EZ8ivk5c9cCokv3U3uxfvzsk9MR+
	 UFCyLP82O9ENPxah4l+CYuN73nGr/XhAXgd+Zd1SvL1vhDQf9Xy+vTuiq02nPt3pn4
	 AeV040vRzh9b6P5J+FVjZi7fbzbwaOgPtiUDvSZBFXGXsyPb5NSUESSYZRMO+6B2iN
	 zGJgNcdsZLcd0HHvfkglGpOFWj16NlId7bLyA8gDQy2O8N/6lzKh59mUN/wwcYjDQT
	 4TT5bAo4UJInw==
Content-Type: multipart/mixed; boundary="===============3227720252816238364=="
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
Message-Id: <c66da142fa61e8dc93688e93a74bb78d8248bf2e50f2ce4b5e8867b1d8982e21@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-22-song@kernel.org>
References: <20261201042201.3199928-22-song@kernel.org>
Subject: Re: [PATCH v3 21/22] riscv: Mark helpers called from noinstr code notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 21:48:52 +0000 (UTC)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3227720252816238364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> riscv: Mark helpers called from noinstr code notrace

TL;DR: Possible incomplete fix: two plain inline helpers in
cpuidle-riscv-sbi.c, run while RCU isn't watching, may become traceable by
ftrace/BPF fentry once inline stops implying notrace.

> diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
> --- a/arch/riscv/include/asm/cpuidle.h
> +++ b/arch/riscv/include/asm/cpuidle.h
> @@ -10,7 +10,7 @@
>  #include <asm/barrier.h>
>  #include <asm/processor.h>
>  
> -static inline void cpu_do_idle(void)
> +static inline void notrace cpu_do_idle(void)
>  {

The same cpuidle code has two more plain inline helpers that run while RCU
is not watching and are not covered.  In drivers/cpuidle/cpuidle-riscv-sbi.c,
__sbi_enter_domain_idle_state() is __cpuidle and calls:

	ct_cpuidle_enter();

	if (sbi_is_domain_state_available())
		state = sbi_get_domain_state();
	else
		state = states[idx];

	ret = riscv_sbi_hart_suspend(state) ? -1 : idx;

	ct_cpuidle_exit();

Both sbi_is_domain_state_available() and sbi_get_domain_state() are plain
"static inline", for example:

static inline u32 sbi_get_domain_state(void)
{
	struct sbi_domain_state *data = this_cpu_ptr(&domain_state);

	return data->state;
}

Their out-of-line copies are untraced only because inline implies notrace,
which is the situation the commit message describes for cpu_do_idle().  The
compiler can emit out-of-line copies here as well, since __cpuidle callers
carry __no_profile and __no_sanitize_* attributes (for example with clang or
KASAN).

Once 3c5bdbf65e31 ("compiler_types: Move notrace from inline to
__always_inline") removes notrace from inline, could those copies be traced
with ftrace or BPF fentry while RCU is not watching?  That commit does not
touch cpuidle-riscv-sbi.c, and no later commit in the range seems to fix it.

Should these two helpers be marked notrace (or __always_inline) along with
cpu_do_idle()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46748297297
--===============3227720252816238364==--

