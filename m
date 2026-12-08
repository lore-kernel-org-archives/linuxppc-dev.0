Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2232606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 07:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UWXQtHg4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk9452kfvz2y2B;
	Tue, 08 Dec 2026 18:06:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::a2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796713573;
	cv=none; b=kUk9C1YKyCFltaV3ucTWiE77HVahIc2BcWB4HG7qGPbzjeba5xA5PI2d4IHCMbnCI38xTeqLHxQ55f+sb3PUaDF7D6DllNS6ds1Tk9Uu1AGb1czssYE1VkpBTI7ilE35vpNeeh5x9X3mPKtU4aegVek2op359u4g37ChRhKUHqunca0jPrxULJB5LoZO9kaCoGjwTvBLajT9EH2ehUjyap/70HONOV1rmelT8ncXWLwMRGDt4IwyT4o+cvS6MX68vw+fhEaFpS2gw6XJCDJQW2Nn87VtToP0KmqmwKhS8te+5JnTt9I0S9QO2fQvKaVyJnHhMy/nvQ/PzmVUIvVsgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796713573; c=relaxed/relaxed;
	bh=bMbfdY1LkyqBL9VVKzHrUAjOIhMP8OBYVis++bB9lRg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=BA9dNOTT2PH0fNy/Fnq4Didiugr+qvCeY5437XJeApsOdt1vUyo8/jqnWHj3Rw4MblZA5ilRNSdUj9lbs9qoIsfjMD+TzkKL84wv5cyS8+KpuqP9WdbuPV43+kcI3Up7ry2eUTaE9NROmFAGU36hWH9DttD4uuF1H0uC4qq2j3OwHTXlrpsZhFxAZH8w3WWTF5GvZpIo7rkuRdZFxJtMAaxlagYuRTQ9fMvHFHHueMbaoo36WU4K4vBml3D973m8DLorcaRBtl+JFpVcXHQyZxkRpJTuvj61qxltKjM13p0a8XO0V2jAuj8OsCIIG3it7qIrlEJ83zk8J+AB8QQ46g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UWXQtHg4; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::a2; helo=mta0.migadu.com; envelope-from=baoquan.he@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UWXQtHg4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::a2; helo=mta0.migadu.com; envelope-from=baoquan.he@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-162.mta0.migadu.com [IPv6:2001:41d0:1004:224b::a2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk9414zKMz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 18:06:07 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=n4x7CFfHIMjVIy5s7WFs+LAkznrWO2gp3gX4NDiv/v8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796713548; v=1; x=1797318348;
 b=UWXQtHg4I9q18SLcO3i7cnF4WL/X/SZ+6allkw4QnJSCqOqZ6+GXtVLbAhVun1NCbokqdHAk
 tTOA5iy9Jg0qHHjXslA6lKXkH9oZKW6cPfyH638Sc7j9ZPZY4hj0NfIwrZEnAl1bFiTAQdyWZkS
 fl6PqqArzgYAts5EOwfYDlJ4=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by mta12.migadu.com with ESMTPS id fd44ee9ff32689de;
	Tue, 08 Dec 2026 07:05:48 +0000
X-Mizu-Trace-ID: fd44ee9ff32689de
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 15:05:45 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH 1/5] crash: Add crash_update_fdt() helper for
 architecture FDT updates
Message-ID: <axesSbdHevp1Qe6p@fedora>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-8-srikar@linux.ibm.com>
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
In-Reply-To: <20261208062522.536576-8-srikar@linux.ibm.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/08/26 at 11:55am, Srikar Dronamraju wrote:
> Some architectures (such as powerpc pseries) modify device-tree CPU nodes
> during dynamic partition reconfiguration (DLPAR) rather than on generic
> logical CPU online/offline transitions.
> 
> Introduce crash_update_fdt() and an overridable arch_crash_update_fdt()
> hook so architecture code can update the loaded crash kernel's FDT
> safely under crash_hotplug_lock() and kexec_trylock() without racing
> with kexec_load, kexec_file_load, unload, or panic.

Isn't it that it's added in ppc side, later can be made generic once
other arch has the same handling? I didn't go though the whole patchset
carefully, just a brief checking.

> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>  include/linux/crash_core.h | 29 +++++++++++++++++++++++++++++
>  kernel/crash_core.c        | 37 +++++++++++++++++++++++++++++++++++++
>  2 files changed, 66 insertions(+)
> 
> diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
> index bc087124cd78..9c79eee0c721 100644
> --- a/include/linux/crash_core.h
> +++ b/include/linux/crash_core.h
> @@ -38,6 +38,19 @@ static inline void arch_kexec_unprotect_crashkres(void) { }
>  static inline void arch_crash_handle_hotplug_event(struct kimage *image, void *arg) { }
>  #endif
>  
> +#ifndef arch_crash_update_fdt
> +/**
> + * arch_crash_update_fdt - Update the loaded crash kernel's FDT segment.
> + * @image: Active crash kimage (kexec_crash_image).
> + * @arg:   Architecture-specific opaque context passed from crash_update_fdt().
> + *
> + * Called under crash_hotplug_lock() and kexec_trylock() with crashkernel
> + * memory temporarily unprotected. Overrides should only update the FDT
> + * segment and must not modify image->hp_action or image->elfcorehdr_updated.
> + */
> +static inline void arch_crash_update_fdt(struct kimage *image, void *arg) { }
> +#endif
> +
>  int crash_check_hotplug_support(void);
>  
>  #ifndef arch_crash_hotplug_support
> @@ -98,6 +111,22 @@ static inline void crash_save_cpu(struct pt_regs *regs, int cpu) {};
>  static inline int kimage_crash_copy_vmcoreinfo(struct kimage *image) { return 0; };
>  #endif /* CONFIG_CRASH_DUMP*/
>  
> +#ifdef CONFIG_CRASH_HOTPLUG
> +/**
> + * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
> + * @arg: Architecture-specific opaque context forwarded to
> + *       arch_crash_update_fdt().
> + *
> + * Acquires crash_hotplug_lock() (a mutex, so callers must be in a sleepable
> + * context) and kexec_trylock(), unprotects crashkernel memory, invokes
> + * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, and
> + * re-protects crashkernel memory before releasing the locks.
> + */
> +void crash_update_fdt(void *arg);
> +#else
> +static inline void crash_update_fdt(void *arg) { }
> +#endif
> +
>  #ifdef CONFIG_CRASH_DM_CRYPT
>  int crash_load_dm_crypt_keys(struct kimage *image);
>  ssize_t dm_crypt_keys_read(char *buf, size_t count, u64 *ppos);
> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf899..7d12157c1ce6 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -731,6 +731,43 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
>  	crash_hotplug_unlock();
>  }
>  
> +void crash_update_fdt(void *arg)
> +{
> +	struct kimage *image;
> +
> +	crash_hotplug_lock();
> +	/*
> +	 * kexec_load and kexec_file_load serialize on crash_hotplug_lock()
> +	 * before acquiring kexec_lock, so kexec_trylock() only fails if a
> +	 * kexec reboot or crash dump is already in progress.
> +	 */
> +	if (!kexec_trylock()) {
> +		pr_err("kexec_trylock() failed, unable to update crash FDT\n");
> +		goto out;
> +	}
> +
> +	image = kexec_crash_image;
> +	if (!image)
> +		goto unlock;
> +
> +	if (!image->file_mode && !image->hotplug_support)
> +		goto unlock;
> +
> +	/* Needed in order for the segments to be updated */
> +	arch_kexec_unprotect_crashkres();
> +
> +	/* Now invoke arch-specific FDT update handler */
> +	arch_crash_update_fdt(image, arg);
> +
> +	/* Change back to read-only */
> +	arch_kexec_protect_crashkres();
> +
> +unlock:
> +	kexec_unlock();
> +out:
> +	crash_hotplug_unlock();
> +}
> +
>  static int crash_memhp_notifier(struct notifier_block *nb, unsigned long val, void *arg)
>  {
>  	switch (val) {
> -- 
> 2.52.0
> 
> 

