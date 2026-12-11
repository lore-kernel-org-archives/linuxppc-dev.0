Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA088606A327
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 23:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzQxxjz1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmQ8w0b11z30Tf;
	Sat, 12 Dec 2026 10:03:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797030191;
	cv=none; b=mTgq1LQqAAvM07j5rvNAtg1s4voQvxO7Z8DUSu5y5GSlQFoXw+il5j+yEKx8Xl1ezhRj+T+hCyLBcb1fmEtqGj4tVGYztHYcvb0u0jNFUwoSscRKtn3A5MZNcb7OZr1DMSo234HphbrohWt3H4cCbwEACkl2IOvC3uJY77T44VA6/VLsc5q3Fc7rnXin2Zqmelo1dP0YDe2VlX6YYtGwISNNrN99iAFtHcs0I84SNspTipaEb1DiINgBpVjJERofpUzBa0wY6RMkd0sXo1519n9mFKfHzxzpKyLxmOFpoqjLsKZptkytZiH0lwhvUqVJ81biM/fd+0x7Q6WckTHGvg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797030191; c=relaxed/relaxed;
	bh=WqddftXuC+k+DXX2hRX8jVgWGrlczwcUsgdc4gliawk=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=dj2PLFFMTTKwihH6swBRUDzPSkOK8tiABt6s87UrYGHYIfn+0x+U0tzz0FKmp+dA3ETEWeXKwLT0u0xJVs9JA4k63aeeOGpjClvKP/koEfnEES7XR/hLWbrZ18nfWHS2wXgWmQXTbrNLOymvHRTbHXwQwUuZ5jnLsENOIEKJacADyTI/wOiVMZNROfBq/Zy8n1w5/b9hTlS8L9FiH+RR6wAm5kmTaBFjfLgFbDHTFDBGB7pEt4fiH89isrqMOfW2hGIjicPYQF4aFOWl484bbYQzNKOFPRm/xVCkGyNcBBZ1ZUeppV+72IOciMjTIvhf6DYOMxD48Ge7rIIsK5no8Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzQxxjz1; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzQxxjz1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmQ8v2lXMz2yjV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 10:03:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BFDD2611E0;
	Fri, 11 Dec 2026 23:03:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35B531F01562;
	Fri, 11 Dec 2026 23:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030188;
	bh=WqddftXuC+k+DXX2hRX8jVgWGrlczwcUsgdc4gliawk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hzQxxjz1qmEqsj1l2VHRHgplIhnS7YXZOfmtIU8Ihh1TmTsV/qJ1TGWjGvJredOV9
	 yPz3xGGBAKHgMG+Lq2wxAmFp3pos+YFKuICYC3U5YRBv+r6q1OBnWJv9xFzYYICqHm
	 feL6AUR1txrN+rpZVstpqMVuwIN3UMKHNg/4hxD6Q9c30WSr8Qtxf/FDIcu8eswOOQ
	 0xxLBHDgpDkZLVdcTIpVRAwwexNP4Pxew5lpS4D7n3VALkNuQc0+tiiwx5b5HZBqGK
	 Xw9+yCHXy35rcUsu95766ZOq3YQ3wlFrMOOC9PavAUCl+O1bsNTyPMZ3Wnuu3Edx8y
	 iFRr8DP3RLbWg==
Date: Fri, 11 Dec 2026 23:02:54 +0000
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
Subject: Re: [PATCH v8 20/22] ACPI: APEI: share GHES CPER helpers
Message-ID: <20261211230254.0e266d84@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-20-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-20-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:25 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> Move the remaining GHES CPER status-processing and error-status pool
> helpers from ghes.c into ghes_cper.c. Replace the local processing entry
> point with a wrapper that supplies the device, source descriptor, and
> notification context to the shared implementation.
> 
> Export the pool and notifier interfaces needed by other firmware-first
> providers. Provide the architecture memory-error fallback required when the
> helper is built without ACPI APEI.
> 
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
Other than the possible issues Sashiko has higlighted this look fine to me, if
large.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

