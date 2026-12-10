Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A70606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 00:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSDFthXV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlDdW02rrz2xwN;
	Thu, 10 Dec 2026 11:50:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796863822;
	cv=none; b=ELUtqKw0HKbHe3Qwu0H9T8Sw1BEhRAA3vJUVQO5JlEXwyQRR/lrr8kyUaLSBjeKo/+8rcY/pMJfbnkJK+CPM3UnWyF9+vaF20d7BafTCznGgtwenRRwdhH8m2tFHs/9vMnJg4PnmmCVMNjYB5xyVrmP9OzGXv+cdUW8jhfaGSaHoRC3+WkIDuUpk2ZYA0WztdI5Q0iNFO11GRLxjfog69uMSkby7JvJ1+pbTKd0rB7BE6wAlcKfFpVdilxqdrF+236YLdOkmnrucgjaSufkqvvDAufJRanZN5yUsz/o00MGwJ6aXuhz6Bo2TLPHS3lD2Fhji8rvWPyDiUcGY+Vbl4w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796863822; c=relaxed/relaxed;
	bh=Z9lNO6TcwrMExGvFOKu6QYOHsr5NXS78s8mIEqdHTvo=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Hg31zkjMFodcjCtdTSqA5L3XGNwUxpr5rWBN1jL2CeeFH0VHZCPYO3dgT2nSZ7SGr7mChUfPQ2zhrVcwwg4zqzUWuXbsY7wh1OZ9bX9JGHjueq278Uu2r308s4iw8Xtlw142R6biWdJTqZ5wknIYSHpmzp02QNN3n17Y4yuTpqyx156OaipsiSCYgJ/Jr6forURYYL/xlcLwoEhGIdohKjw61g229Dx8kE6iZxf+1leHcPNERMSAjb71BkVu+NYUbi6kwrl4Iz88TTQB2bjyMEY6ONxIwX76eTR4BOKnKgdGr14WJpuB/h8IaQPocmHTbeiX5T63JRG3L2wnGkGykA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSDFthXV; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSDFthXV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlDdT6bWVz2xnh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 11:50:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C262062170;
	Thu, 10 Dec 2026 00:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC60E1F00A10;
	Thu, 10 Dec 2026 00:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863819;
	bh=Z9lNO6TcwrMExGvFOKu6QYOHsr5NXS78s8mIEqdHTvo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZSDFthXVcfkSlW5eHM5OU8GGRp3WBDLDnx0ozD1nU9mQwgI7FF2hB2euthTvVGa3a
	 /v4dsiz4XpxLKfKu4n3P5QaESHxpTD17uquYVssaPxBKskmwq+c8zHTICcGk6i0AfG
	 aqH1rZ4oqTkWAU4UhUSoVoOQR8Bnx5MrHzHpkVij0fD/e289dJeeTyc8TjrxRTyKFU
	 q1bIbHzRGJnIg+78gKww5uBKAWODfy6pixpb3txr3wAyqUuVZgGirqWjr19WMILd4z
	 6LbvZPjOU0rVHDBELowDDh4kJhz7hDaFffTeHLHM32+j9DFJy/YNKbZxSsDIo+baBP
	 PttL9rKHsFSeg==
Date: Thu, 10 Dec 2026 00:50:08 +0000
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
Subject: Re: [PATCH v8 06/22] ACPI: APEI: GHES: revalidate the error status
 length after copying
Message-ID: <20261210005008.1ffd8f84@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-6-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-6-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:11 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> GHES first reads an error status header to validate its length and size the
> destination buffer, then copies the complete status block. Firmware can
> change the header between those operations. If the second header reports a
> larger length, cper_estatus_check() can walk beyond the copied buffer.
> 
> Recalculate the length after the full copy and reject records that are
> shorter than the status header or larger than the supplied buffer.

Similar to earlier, I'm not convinced that defending against malicious firmware
is really a problem we want to solve.  But if we do I'd check for a precise match
not a 'did it fit.




> 
> Fixes: e00a6e3392cb ("ACPI / APEI: Split ghes_read_estatus() to allow a peek at the CPER length")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 6344bfc15a50..d4ddf3c79216 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -421,7 +421,21 @@ static int __ghes_read_estatus(struct acpi_hest_generic_status *estatus,
>  			       u64 buf_paddr, enum fixed_addresses fixmap_idx,
>  			       size_t buf_len)
>  {
> +	u32 len;
> +
>  	ghes_copy_tofrom_phys(estatus, buf_paddr, buf_len, 1, fixmap_idx);
> +
> +	len = cper_estatus_len(estatus);
> +	if (len < sizeof(*estatus)) {
> +		pr_warn_ratelimited(FW_WARN GHES_PFX "Truncated error status block!\n");
> +		return -EIO;
> +	}
> +
> +	if (len > buf_len) {
> +		pr_warn_ratelimited(FW_WARN GHES_PFX "Invalid error status block length!\n");
> +		return -EIO;
> +	}
> +
>  	if (cper_estatus_check(estatus)) {
>  		pr_warn_ratelimited(FW_WARN GHES_PFX
>  				    "Failed to read error status block!\n");
> 


