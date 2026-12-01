Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B10606A687
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihdyvUB/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfBG21WzXz3fKy;
	Wed, 02 Dec 2026 06:46:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796154362;
	cv=none; b=N33BDT9eBZWuMEcGkdQhtyWhbVXAbBrwUvOxWLVMdKd0dgLjA0hos6NslJ4cLRSJHiXp/pG0H3vkFcKVU04/jPu7AfpR+QN7Yvueiy3UwST0Bzzp/rfPAAFvhvAotC6oEov0jcifhjGwJBi3lg1tlq0acShNSqpo+Sx/PYLiWPvszqrXgRWqemwmvufEJffozFX9aoyEfyI/jU+Dv5FP4IUUOTY7QWSiNmzlY5UWchPYlRMDs7+0r2IAJ8e/ywWgBLKHKEvzT1lauz1y0IaOiDhd8eueqwCpz/2zcznRhlJRo1eZJjmPWIWxDqL6yebqOTxOHJIeV1Q5f7ItU5jwAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796154362; c=relaxed/relaxed;
	bh=6wdXBE+RltHMdT+PJz161w8I7DBIuRjsF8P16qItBGQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=C5qADDgSAthz7LmF0XcN9OT7JW6VnoZl7jpnuuxGzdg4w9E43QK5B5bBm44NHP8Kkm99XKHwuOHLcpyMHx7uav5WX+HcOeZNGHXaTIMx8JXadNe32VGoldKpZhJFHWjfZ6GdysysUti35Uxsl4Ke5jSIc8gsaIX2+MaEANw+MMseEtnBpllH10O9VsDrwsO7VaIirA1K56i2FsPsgCzmHe3GBccMsRsQiZyZPNbFXG+dkMpnLbDe5gAPD3LkQPoq3GKgJMu6EtV73mOfMc8c2b3B4x/itK7xjwMQvuecddiLtJOKduTKODopqsiyU9wifw0SkgUioFeGqjmZD52tEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihdyvUB/; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=srs0=an44=ju=paulmck-thinkpad-p17-gen-1.home=paulmck@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihdyvUB/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=srs0=an44=ju=paulmck-thinkpad-p17-gen-1.home=paulmck@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfBG140FXz3fKw
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:46:01 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D294611CE;
	Tue,  1 Dec 2026 19:45:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E171F000C1;
	Tue,  1 Dec 2026 19:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154357;
	bh=6wdXBE+RltHMdT+PJz161w8I7DBIuRjsF8P16qItBGQ=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=ihdyvUB/4Ec/XVNosMIMacM9Gwce/t15AZs3B9bp649bdpDgOEP4JmtrzfnVjzk8E
	 v3Mc6JYzJtlGSmWFwAB/ChEYl8QWqAOR1xkOGOwG3PMDguxiRkB5EhxPcPS0iI3+Cp
	 OfVCP/xEI7Irwe/phn/p183XaqNvOUDmcB5YKqustRsMlifSMlavymdz6aWk+iOIyu
	 UVqPKHdE9WXDNTlZ+qOAgrj5LetTBzRtw3CgqHHcDr39w0uwpQdY3vj2ODnsFPwlrm
	 afHEX9L8DjMvv9qsmQWfGr/RnQaLQRz3WuMQ9ygObdWq+hB4o8nBQve+q3g2+7I90O
	 B7uJF1ugSb46Q==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 91973CE18FD; Tue,  1 Dec 2026 11:45:57 -0800 (PST)
Date: Tue, 1 Dec 2026 11:45:57 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org,
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
	peterz@infradead.org, tglx@kernel.org, frederic@kernel.org,
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 11/22] rcu: Mark the Tiny RCU rcu_is_watching() notrace
Message-ID: <8ac715bd-da0d-40f6-9bd0-64ab9e35af1f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201042201.3199928-12-song@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201042201.3199928-12-song@kernel.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:21:50PM -0800, Song Liu wrote:
> ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> taken the recursion lock. The Tree RCU version is a notrace function,
> but the Tiny RCU version is a plain inline function. An out-of-line copy
> of it is untraced only because inline implies notrace.
> 
> Mark it notrace explicitly. No functional change.
> 
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
>  include/linux/rcutiny.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/rcutiny.h b/include/linux/rcutiny.h
> index e56ded733b1b..38a3427de0c7 100644
> --- a/include/linux/rcutiny.h
> +++ b/include/linux/rcutiny.h
> @@ -123,7 +123,7 @@ static inline void rcu_preempt_deferred_qs(struct task_struct *t) { }
>  void rcu_scheduler_starting(void);
>  static inline void rcu_end_inkernel_boot(void) { }
>  static inline bool rcu_inkernel_boot_has_ended(void) { return true; }
> -static inline bool rcu_is_watching(void) { return true; }
> +static inline bool notrace rcu_is_watching(void) { return true; }
>  static inline void rcu_momentary_eqs(void) { }
>  
>  /* Avoid RCU read-side critical sections leaking across. */
> -- 
> 2.53.1-Meta
> 

