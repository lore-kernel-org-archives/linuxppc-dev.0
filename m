Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD68606A327
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 01:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0zkqHPl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlDsR1YBJz2xQr;
	Thu, 10 Dec 2026 12:00:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796864443;
	cv=none; b=OzyI3E1MvRt9HLKGU355a/gqkxOs4PXH8rTrzWUXeM8s2mysf0bT93DtjEv7NKhsydXCD16wMe58ARYa5H/cloEaJaW+E0/2J3yBwn8rKcOFeELHWF8SIqwSZPGh0gEYhDmIyZsFGFqLYVPuDo2RTIfmh/JavN8E26ntjl2tNv1iigOJmbtK3CQTIfjU3XvV52xDnGqZnR3uyvivQoMugH3C2B1F2a9xv7cjs/o0EE+JjKrlQe/JDZ7jtbVPeWmOdByfNC5V1D8nWKdLL5jikskudu8jOl118Wnx8X5pwv+bfDaFSdrBu/NOubfEkrbecT2MDXbAykNMQgQAo3ye3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796864443; c=relaxed/relaxed;
	bh=Rr8pMY1QHmrpJMRgQTZsnMh2brbipiYXsLAPt0DwBrM=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=apNEXs3U/yT9pqzNqx6NxhTX7ZhP4O/KId1Z6jnusVkmeLzzPy2H4+9UbjkwzuPDEmjtDJy+rezT6dZK2CetaPKxIEauLwzGKyHbrp0TZdL0njZwgOgEeJfpuCi+TpxposDOyaWK4i8j6eLCz9upWwCXYLJgi9tEdkkcQLpXAkh8YtXVer5S8JgvfJ0VYFZyvQyfdjxon2hQSGuOczbQG7PPkM2gs+Y2kdK3CX7wnYa1ATWU2C+DqRdicUhCmCIBDM+Rj+LTL5Zwfi/sdV1AYymD6BuOYpsZpL/e89pH1BIneV68UKjQzu/Uc7flez8tK3CI5Wg7MFmIeUi+HSmYTA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0zkqHPl; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0zkqHPl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlDsP6QX1z30Lw
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 12:00:41 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D00DF406EC;
	Thu, 10 Dec 2026 01:00:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76A71F0092B;
	Thu, 10 Dec 2026 01:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864439;
	bh=Rr8pMY1QHmrpJMRgQTZsnMh2brbipiYXsLAPt0DwBrM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=N0zkqHPl5lhjuBaxak5qcrTW8SMViD/C5eyYjAzD4KkYlm9/ObsH1fvOiTOGeXn/9
	 ZWiXt48IVeusQc5wfGir0ejiUPf6hgqI3e+/GgCmKCgkOfoI4jp5ctMUiF+UHmvZU6
	 /JyWZ+Tb668WUdLDv0qFD+FAFGuz/Xiiq80XhU1sh1Lag8HWdZoDZvW5e2nRzt0eEN
	 LXsXvvsA9UcLjbN7Z3hpihSRiQVNLMLgUW2lQsVDGG8SAoKZ+Bmi2rUk2VaE0jOzNk
	 dpCym+7JaFOBurBU7VoBGO1NdY/Yr51LczTLIjwb7VkycQzrrDmWikQ7kwgp1My3hL
	 j8pEc7Zdo4lMA==
Date: Thu, 10 Dec 2026 01:00:26 +0000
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
Subject: Re: [PATCH v8 09/22] ACPI: APEI: GHES: allow the error status pool
 to be extended
Message-ID: <20261210010026.7946f512@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-9-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-9-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:14 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_estatus_pool_init() always creates a new pool, overwriting the global
> pointer. This is sufficient while GHES is its only caller, but additional
> firmware-first providers need to contribute capacity to the same pool.
> Concurrent initialization could also replace a pool that is already in use.
> 
> Serialize initialization, create the pool only for the first caller, and
> add a separately allocated region for every caller. Destroy the pool after
> an allocation failure only when it has no existing regions.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260518123939.A9E15C2BCB7%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

