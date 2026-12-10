Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A86606A329
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 01:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFbf53Bm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlDvS2vVrz2xnh;
	Thu, 10 Dec 2026 12:02:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796864548;
	cv=none; b=aU+oWpLuhhGOtlRtGhMi5tiWAeOCmu4WR19Tg5+QXIh5/GOBoxV0jQuKtS5JH96vs6Adz5h+n8XPC9RJSgrVCiIuSLkpP/3KcQ9LAf51THMzsChf1FhD2M+aHP+nJPBmr08a+zotKXuCNHcnXKBALEOnsWvdIBamYQl78/oelGMtku///RIutNctAbr4XvZAjZWRYZkp3mEsawTiQ4864KnMKXFxhx2SlHxt1Eynna7ju2tYzZxK/vp+qK7ZfKTQnKQBLHhTbxlDMP0S8t5xmYYyP7VKwIlP/wsWdrUsNBKhShs04CVee2pR3FPkjPs1Y8UO05mv2w6e9yW5z9xZ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796864548; c=relaxed/relaxed;
	bh=qoEWIm/CTkV28tacijiCxT39TwELLdrbo/ztiRdaP/E=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=l6aHRtIEL11UfwtDhQ/e9epAKmMpct4uB3SagF3L/GdHL8U4kbTIPM1tRmEr+J86Z2PfimCz3D3VoYNztIP0M9i1M9oRnK1ZnN1eqYeHu5KSuU6Rmljq1N2a2pGn82/ophPkE+yQVtyU2vKW4AAOFL3bU+5kEQzwEorjo3bdRGifrNm7eVknyeBDZzaDWOWAHXTe+PLfqDfa8FetCYGv6ig097UqjDnxh8M3pLsxdCHsmxdpL7O5uR5o3u07Jtg5SpAZm7tCNMfaBVvqCk+9QIVcadXbpRFRB92SK0/67A4rRaDsUPEj67lYux1Iyp4DYtm8HH0Wx+g2eDP948lW2g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFbf53Bm; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFbf53Bm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlDvR5784z2xQr
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 12:02:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5FC37618BF;
	Thu, 10 Dec 2026 01:02:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56521F0092B;
	Thu, 10 Dec 2026 01:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864545;
	bh=qoEWIm/CTkV28tacijiCxT39TwELLdrbo/ztiRdaP/E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dFbf53Bm37CvS4EIY21ElMXiVXaVtVZraVdHMSYp0prgCt3COG2119TOkgCPX4UXu
	 7iq1rfbtzuOrgr2OUhrcBm4eRo5XUWyNS7g3EubaPD92fDpvS9hiHN3ZHO/fCEmxL3
	 MMDpoM0V0wAkWI2Hi7Nnf1iNzf4fz3I4opCvGT/CQsYNxSyhrZ8mbApkDf4/3knbTq
	 eox0C2LxXjZfuU3OVKd+aHZpRQZ0BLzGPeqYNu0Xa+2l+ztS5gyZdvgg8L4TP9EOrc
	 A/RuCcAwNPBsDA1FSFS3xdSkAqG03rSFDJDwXw5PTn8Kij7yHXgg3qhGMlFD9xKsxT
	 jM5d22Uh/XD5Q==
Date: Thu, 10 Dec 2026 01:02:11 +0000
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
Subject: Re: [PATCH v8 10/22] ACPI: APEI: GHES: keep task work valid through
 error reporting
Message-ID: <20261210010211.192a8272@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-10-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-10-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:15 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> memory_failure_cb() returns its task-work allocation to
> ghes_estatus_pool before handling the result from memory_failure(). When
> memory_failure() returns an unhandled error, the diagnostic path reads
> twcb->pfn after the allocation has been returned to the pool and may have
> been reused.
> 
> Keep the task-work allocation valid until result handling and diagnostic
> reporting have completed. Return it to the pool through a common cleanup
> path after its final use.
> 
> Fixes: c1f1fda14137 ("ACPI: APEI: handle synchronous exceptions in task work")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
Fixes at start of series.

Otherwise LGTM
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

