Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C40606A325
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 00:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2Wte0Ll
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlDls3b1Jz30DZ;
	Thu, 10 Dec 2026 11:55:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796864153;
	cv=none; b=T+D0g42dwi00uh4C2MiXwKoQu/u6kHQDlbL4BOLaRqD8AdaD/c5NYHhd9/CzKyD+qiMAFxviE+H2vkona/Xpffv9Fk+vyhbFpCfI1PHIkxaF0e2Me0JAzin1OwXjBxAOFPrdr1CsywXkRmO66pTXwPX37n8d3wu2mVCamct38k2bwN2zUuMZa0ro63nBSrXvaEsX1m56Mvs3lQomA1SwZWuMq+lBvHCWlg62MNNEi06T/MaGr7HBQ6c0hXn/QsWjNKlFwLU7Uz1eR+lQEXbl9kbrppN5ZzaFj5u1wCXBsU0wPrJ2KlzShIRzz+RcIyCj1lUHJCxXE5s/4XLH6zm+Og==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796864153; c=relaxed/relaxed;
	bh=EJ8I6noW/Lowuzn6kEtmMshkaXRdBT8UVpoa30Pv7H0=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=LCxc/3rkb1Wo+DrYh/ldKtNLgoHmTs2CTeckJHNIRamTsf83PuZ18lVMpmau5uuPuyZ/x9p9zvlcxJbRiEKIti8QinKkbRdD2tNoxdqAHQdHx23K/5QrLh3LBzYB2y3B8QHDxGQ0GqjVf/K8NcaY2qpWI0Y0IVzJZnfDB9s5NKfNmaG1xqSd/rrn+y26JdKJfA+Fvmht+9u7nTCyFwQimeYBO4OYXdlqmzq9/SdrwfhNXeqmjNx/LwrJBrqJ3ESABcMSDus0V5zpxzkMe/4Pk5vAv0pnRya9nqfzFenwGGnN3O2P4oKV/EwW46FRsBNdw2nujrIWyiRLottu4Kbk1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2Wte0Ll; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2Wte0Ll;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlDlr2yrWz2xnh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 11:55:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 471A643C0D;
	Thu, 10 Dec 2026 00:55:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F116C1F0092B;
	Thu, 10 Dec 2026 00:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864150;
	bh=EJ8I6noW/Lowuzn6kEtmMshkaXRdBT8UVpoa30Pv7H0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=S2Wte0LlmhM0gJ/2TenmiBUliopu+i6IJrwK6neo35kv8KIbRy3SGXCj8tGyHTkCw
	 tGqkNznXGAN/EoA778jv3CKOnnFSTAm3nxFlnq1xN4gD8BazhSvqtuFspgEAY+P0ET
	 +h9Xe2yQanKjUFLJcQ/GnsWhISZ6D++zijYW0QI3Qi0UnGa/DrCI4A8JLzJaNWCEaj
	 geWz/tHk4BSOoWEkWtxjMiFiWiFAH4vwXCPWgnLAc8ltsI9ChDrqTYZQTvu4+dEeIc
	 6DGOjO13AHCA8R2T3qnK/s9IpHsrF3/suuzKilUWA8zOSiW39hf4yN6vW1aYPFF1Lh
	 jT5wM0NzlcIBA==
Date: Thu, 10 Dec 2026 00:55:36 +0000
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
Subject: Re: [PATCH v8 07/22] ACPI: APEI: GHES: free an estatus cache entry
 when no slot is found
Message-ID: <20261210005536.5608eb13@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-7-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-7-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:12 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_estatus_cache_add() allocates a new cache entry before looking for a
> slot. If every populated slot has a zero average period, the selection loop
> can leave slot at -1. The unpublished entry and its allocation counter are
> then leaked.
I'm going to guess in practice that never happens, but the code is easy
to understand and perhaps easier than reasoning about why it can't happen.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> Return the entry to ghes_estatus_pool and balance the allocation counter
> when no slot is selected.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260617141000.8392A1F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index d4ddf3c79216..b38806d205ab 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -1233,6 +1233,10 @@ ghes_estatus_cache_add(struct acpi_hest_generic *generic,
>  		if (victim)
>  			call_rcu(&unrcu_pointer(victim)->rcu,
>  				 ghes_estatus_cache_rcu_free);
> +	} else {
> +		gen_pool_free(ghes_estatus_pool, (unsigned long)new_cache,
> +			      GHES_ESTATUS_CACHE_LEN(new_cache->estatus_len));
> +		atomic_dec(&ghes_estatus_cache_alloced);
>  	}
>  }
>  
> 


