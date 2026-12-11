Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF430606A329
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 22:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzunxUqC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmQ0f0HpRz30VM;
	Sat, 12 Dec 2026 09:56:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797029761;
	cv=none; b=f8kviIHmX9KPCreT2pQpoUNJ4OQ5Btao051a36nuOu7K6bIg5ASt9LbZxgzZxO3gB5b1TGIbnmGDkW088TsW13PWS5om6JGJOHnpz4G9H/c4HoQcAzaeD4EvTzD6DUTt34sFiscfqkL9gwt7RzpbulhyyraDN6uXDe3ffxG8IPqkcyX8PPja2wx+Dj7E4ZDfT1j9KD74RST0FCNIjT1w0pVnodxC0bVM48tyZT4gjmedXyFRccFnX0RmHDyu8IxsMNpB2hP+cLKG5pF7ah/OMfBJJ8B4bztXJOJQODUBfqd8rqrzAjJXJf5LueG6GOADckD6hLjRXTDft+78FOtxzw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797029761; c=relaxed/relaxed;
	bh=b0KJqKBV446z0zzfFgHkzY5VXCZgdntWU/awX2TmaAw=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=QYd3mibsZxkvD78fkJWiP34Xp2B6X2eIrR6giOX5xBEjvmGPsNDs1MG4hdamhRmUfTaJjkZ6hDjY0fiha2EnYAV8PlwvPdm5RGPeq+17l7Pm7Z6ePwVOYH+CyVRSixsSXKJy0+0puuT2670NjzsOHqOKFT/USFT7s19bQMOFlqNfP5wgeHidaYHDee9nJ42NFmKQy90TTmqNpQayt3ahZtMkcnh6eLAU8huTjOBAsmGFBnPcEzzFZdBmuixuLRbInZtYdgSIyCNQV6qzsAs4I6sLcmRxlTtlufOuPRT7wXCxT1JLmdYuK8PFeAKHor5V0MjgWK1xqkAfznlbKoyh1w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzunxUqC; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzunxUqC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmQ0d2NBnz30Tf
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 09:56:01 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E432761CA6;
	Fri, 11 Dec 2026 22:55:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46B4F1F01562;
	Fri, 11 Dec 2026 22:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029758;
	bh=b0KJqKBV446z0zzfFgHkzY5VXCZgdntWU/awX2TmaAw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EzunxUqCU3kvl/lkIjCeJb915p9O9pg+jMwy+Uk8ZP6G5jd8fwkPSgEbRF8RMx4Kw
	 nwkGOwXM5do7fyC7t4Ui7gepCYLD+ch91omCo3BzFFfLzKSFcnWiBS6E8zzLMhjWmk
	 QbF1KDxLCTE5qIqdNujAMgkDW1zGOz3F0fQU/uCC30Y98nXOHAvoa8Ec+L59Ek44cs
	 QbO47C6MwR8UpMCc2LFkLzV9yziJM58/eWJZdOK72z99y9PAwW4oJtSWGDfmOOf8Wv
	 PjmgUBJI5Al3dH9Ux5veaF3RtXBVZLCX/2HznaJw4iZtVWBZSoz+vaVkGgC31k6UGH
	 EbEqZ0AJ3hIQA==
Date: Fri, 11 Dec 2026 22:55:44 +0000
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
 sourabhjain@linux.ibm.com
Subject: Re: [PATCH v8 17/22] ACPI: APEI: GHES: move vendor record helpers
Message-ID: <20261211225544.7dafef1d@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-17-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-17-157aac88560b@arm.com>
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:40:22 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> Shift the vendor record workqueue helpers into ghes_cper.c so both GHES
> and future DT-based providers can use the same implementation. The change
> is mechanical and keeps the notifier behavior identical.
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>

