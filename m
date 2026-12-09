Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C65606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 23:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5wljixm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlBqR4dsYz2xwN;
	Thu, 10 Dec 2026 10:28:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796858931;
	cv=none; b=ZpoYYxlAVZaM/m9deYpf4+Bn2OvOC4U6f3lU5fbhj9qAK02dbJQNV6oUDx/GPZc6WzsY1vV0o+grjKM2tyqFe6hn+Qo0jP1FR+2pOuUtdTyANgnFVQtv/G75NAI7RbFF+Q6dI/aX1FLpIEvXxuBwE96s33mtx4Na1PRYSPHUn/GrCs0K/unGXjmMAKSQuZfpoL9jv+K8oQKqnMutEmMDXKA0PboaqibEJ4yr7b+dKy2TMbd6bHuvQp4KecEU3w2Z+lHn+G+z0rgSHeFSZ3+1dp4LSLxJ+iQ75aC510vmNx7QJ68M57pXVDRd9JXtQ0QE4fXGETVFw0INvEFyn3OGxA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796858931; c=relaxed/relaxed;
	bh=MuZn343Ofxtaf1cL5gFD+fAt9AZl7QVRu63AXv0Lkmk=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=kIltSaS6LToXz9jj3rSmcznM/IrQ8X8wziHU4NuSWP2nCi3HdNn/VKo6kJbG16xpNFoSwyFyPv60rK3BnMDozdCT1B2nUnnmEsDGKcCcZsW32Iw85suTN7BD79+QsQIlZlcvyBVaLp+0D6w/huKXhm1SrvJ/2XPzerSw+V/H1/uHwLyVWVldpYvatW+F3hYnSBBLJt7oTUv7Xovo4Utjy0sy4hfrpUFhxDf36HiBL8MizD1sVi61vDN4ScVf0KnfvIepAoXkHCXCkJ6pmO4760sdag9bz8RMjH7XwlHYdp/jfg/3vLF+rI3Y8dgMCRyPMXGX1mxoBRzkbtUOuTQOIQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5wljixm; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5wljixm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlBqQ1MjJz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 10:28:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ABBD7600CF;
	Wed,  9 Dec 2026 23:28:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D4C1F0092B;
	Wed,  9 Dec 2026 23:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858927;
	bh=MuZn343Ofxtaf1cL5gFD+fAt9AZl7QVRu63AXv0Lkmk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=S5wljixmG7sruGC7Ux/QRvXWw29NwwbcQifp1MHb45Ig52MJ2ayhwBhSbSpFdp6jW
	 1qIlAfxMF+rFrmKDmPJQecHQYaLSlxOkyIm39OxW2YColL4RT5dwc2KsjVN4vR+S/V
	 t/cLlNLqgjfJkLku7RkHdAB1Dud5T9zW6pqsW/tnK/a7W4PKpRWPEuTXLaVRdrapSI
	 YPlicF6YhpzCzkFovfbPpFH4nOCKrCFMz08eESV0uMkjXZxTo3F7gDInZfMYhXnhPj
	 2Fze5W5Iq/FX/WPPBnfBhxGaZ12QKTKHrUiz44paYjgdqBxsBDa0i3PykJAkzavtkU
	 hppSZS4sX2grA==
Date: Wed, 9 Dec 2026 23:28:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo
 <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai
 Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, Saket Dumbre
 <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang
 <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Mahesh J
 Salgaonkar <mahesh@linux.ibm.com>, Oliver O'Halloran <oohall@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/22] ACPI: APEI: GHES: wait for RCU readers before
 unmapping
Message-ID: <20261209232832.2b13afe6@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-1-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-1-157aac88560b@arm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:40:06 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_has_active_errors() walks the SEA and NMI source lists under RCU
> and reads the mapped error status register for each source. The
> corresponding removal paths delete the source from the list, but unmap
> the register before waiting for existing RCU readers.
> 
> A reader that obtained the source before list_del_rcu() can therefore
> dereference the mapping after it has been released. Keep the mapping
> valid until synchronize_rcu() has drained those readers.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708141859.0FA971F000E9%40smtp.kernel.org
> Fixes: f2edc1fb9c81 ("ACPI: APEI: GHES: Improve ghes_notify_nmi() status check")
> Fixes: b73cf7eaa6ee ("ACPI: APEI: GHES: Improve ghes_notify_sea() status check")
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
Looks like a correct fix to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/acpi/apei/ghes.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 5d888c82efea..18dc77491277 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -1598,8 +1598,10 @@ static void ghes_sea_remove(struct ghes *ghes)
>  	mutex_lock(&ghes_list_mutex);
>  	list_del_rcu(&ghes->list);
>  	mutex_unlock(&ghes_list_mutex);
> -	ghes_unmap_error_status(ghes);
> +
> +	/* Wait for RCU readers before unmapping the error status. */
>  	synchronize_rcu();
> +	ghes_unmap_error_status(ghes);
>  }
>  #else /* CONFIG_ACPI_APEI_SEA */
>  static inline int ghes_sea_add(struct ghes *ghes) { return -EINVAL; }
> @@ -1660,13 +1662,12 @@ static void ghes_nmi_remove(struct ghes *ghes)
>  		unregister_nmi_handler(NMI_LOCAL, "ghes");
>  	mutex_unlock(&ghes_list_mutex);
>  
> -	ghes_unmap_error_status(ghes);
> -
>  	/*
>  	 * To synchronize with NMI handler, ghes can only be
>  	 * freed after NMI handler finishes.
>  	 */
>  	synchronize_rcu();
> +	ghes_unmap_error_status(ghes);
>  }
>  #else /* CONFIG_HAVE_ACPI_APEI_NMI */
>  static inline int ghes_nmi_add(struct ghes *ghes) { return -EINVAL; }
> 


