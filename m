Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB802606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 00:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoNYVEBe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlDRg0Z1vz2xwN;
	Thu, 10 Dec 2026 11:41:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796863311;
	cv=none; b=eg2O49c+qLDFbaVQ4bWqD7wcB8BzeIuwLkgxcXfnYz1BD2LeIkJneizzrNDkm6Gp4mdn599yiLuF/8+TPSVhF8IrxJOKPw9OiU7YfLMSU2Iv+FJ6aR+FcA632wNaqwXx2lFFBVta/oYQ0EEJ/1jcyNDF42gDLa3VU+jMdJESTzgDZfY8ZmKGRO2FyIyXedaV38CCgLHq9KL0lW93+K6PYfWDZbbxiuhnK5xSgIBt6PT40CDWtrfPj3GAsVlYm+mjC/dgUtTkQObpcg8aLcujb/whCn0XZor9F62OeMo3U6oSiGZynTmJR8tly3gMTfn7OR9DHXKP08AWqQEAubSxpw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796863311; c=relaxed/relaxed;
	bh=9Kx2fT1Tb0oFPSmCFcIhc3gD+bi95FSb4Hi7xVMbBms=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Y+tDOZQkpc8r6Q+PBc2yCI+R+TIFAiHlqcFXM9S+zpvtWLFHLxkYA19PwH9SXq4z4zcDv2KKqf4jzn9Tnx6uOOxszlxe4iViNObxpmlHgIQ/VEX+/cUpJJe/eMw9utYydaboaFmjZuSuT40kmE/Ms5bmO8BhoabhSbiCkqVbC2SNZhfKugKX6c9CIDbWgvBlf3+LkpMfJx90QB0YdO85Z9xRd8PeGvgHGqIvNhDdM4dIC50WJg2p2GywJOpknqWVl4P8kFl9yUxfgrgxDXy+QwTTFRNErdlSVT+0F49JFYO5/im01yGWnEJbawBzjcjixGdISFV1oFu0zPWpPacoPg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoNYVEBe; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoNYVEBe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlDRf0HDWz2xnh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 11:41:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6469240246;
	Thu, 10 Dec 2026 00:41:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE6A1F0092B;
	Thu, 10 Dec 2026 00:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863307;
	bh=9Kx2fT1Tb0oFPSmCFcIhc3gD+bi95FSb4Hi7xVMbBms=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KoNYVEBeApMsKlK61p8p0vIu7F+LEjkLq3DHlYy0fHeGK0iAQDKyoT+NENJApDtrK
	 /WP20AvZneUFR1gC2sW1BEDogq8JG4cZBrldkkCnw9dCO4umry2ibDrFGQyZ32wwko
	 16Gle/ygrJ/3X9nFWYBN8T4PhTi/zJvHcGzOvMUEvEuP7EG0HbyhdCrwOGtoY6IfJx
	 DP8o70Wx5NieplBVzEFnZo1/lCMVL55M1x5ZpbFdYHoxr4D3dg4oYS2lJhw6kIFzMz
	 6+9NwuP94dKQ1LDBvj9YCElHv3FjnzIU0A9i1Jncp/mBC/zJdDIBlXYqSPO9/aZ1az
	 HtaYNKRkRoCNA==
Date: Thu, 10 Dec 2026 00:41:39 +0000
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
Subject: Re: [PATCH v8 05/22] ACPI: APEI: GHES: apply read-acknowledge masks
 directly
Message-ID: <20261210004139.48a9fa7f@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-5-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-5-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:10 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> apei_read() and apei_write() operate on the value described by the Generic
> Address Structure and already account for its bit offset.

I agreed with the sashiko review, those calls don't account for bit offset.
They paper over a few corner cases using a check on it being 0 (along with
a load of other symptoms of broken firmware) but nothing beyond that.

I suspect that we only don't have a problem here as all firmware is
setting bit_offset == 0 but if they weren't then fixing this is likely
to cause regressions.

I'm not sure what we should do here...

Rafael / others:  Any thoughts on how this should be working?

Jonathan



> Shifting the
> GHESv2 Read Ack Preserve and Write masks by that offset a second time can
> modify the wrong bits and fail to acknowledge an error source.
> 
> Apply the firmware-provided masks directly to the value returned by
> apei_read().
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index dd3a698990e2..6344bfc15a50 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -260,8 +260,8 @@ static void ghes_ack_error(struct acpi_hest_generic_v2 *gv2)
>  	if (rc)
>  		return;
>  
> -	val &= gv2->read_ack_preserve << gv2->read_ack_register.bit_offset;
> -	val |= gv2->read_ack_write    << gv2->read_ack_register.bit_offset;
> +	val &= gv2->read_ack_preserve;
> +	val |= gv2->read_ack_write;
>  
>  	apei_write(val, &gv2->read_ack_register);
>  }
> 


