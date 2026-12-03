Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EE0606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZDYsKNI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG5N5zykz2yLY;
	Fri, 04 Dec 2026 00:42:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305336;
	cv=none; b=bf2IH2md1LE6Pe5udt32wXUDMu9WyidlhxQSaE7W7NFRPnvU3C1NoziuAn1nCbqZWRy5l6dGQcB/v7Tsbinbui1TbwsjCLqb9DbgJvforUjJmdwlXlauKLCL012FWY8S88NKwNK1mDjeS9Xej5HMlJUrUSTgleVoeWKKPs8jX00G4/HW9+Yx1X9LfQ24Aoh0SBnrXq4zvsLKCqtji6t6hkTse+Jhb06f7PmiLzE79gjbjfIiMoZBH1BreLoNlL6W3LeEv1wiJF4isbyzHpi6tXJlpIWjV4uOHnphVnV2lCIJilUrrW+UZv8B/DfKZ0fwLZ9AXDy8ezhpERZab85ZLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305336; c=relaxed/relaxed;
	bh=TNMPSoNhKBJ4CZBw9yRDU7BRaWVLyIkVPGAqpn1yR+g=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=X0vtRhwhVeWO5mOcjoqALKjvhBtbrUlxV2dlMAKowiGvZVfYgks4hQnugMpIpItlA5o7fHtYJA3HJFBEBSBESkNdFDMd2qUopCdt0KtaeY07f84zFpvwJQgh/8s8kLJuED7JwT3cnmGeqCkzuR6nITuVYjOlkf18153PkRClnvcJ0c6ddxQlGVldtmVGCGc9GALuFw5+ibFS6mpSFlAbU0JmZc/z+JxYIDCBhFN9q56bf+YWkRmZxnlojpQ6I7TL6xjFhUnFHHRr6DC+CCvIgwfEs1JpjaOmUy8aWylYOd5VlSwN7mKtm831O2xQ5CuD5wjnSyoRQDJu6avXNzTSow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZDYsKNI; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZDYsKNI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG5N0gDnz2xLm
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:42:16 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4F790152B;
	Thu,  3 Dec 2026 05:41:42 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 71D0B3F7D8;
	Thu,  3 Dec 2026 05:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305305; bh=Q9TZ1nGdK8WXRuGmRXA/p7AfVXpKxCY3nZdLrQ5YE+A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RZDYsKNIm4W/VWmjxB9+zLiCCo05WZFPV6UfCRE0YchyFvyZH/uvU60vWQqBa+D6B
	 20LGRk03xEi9MyRJVI+FVZQJX0rPeU/l6KeFANmPaGyGwplTTdHb0SStqZYswhqsbS
	 8FnNRhrbKeKWKyoHXQSCqgeh2z00AEqSRVj/SvZM=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:17 +0000
Subject: [PATCH v8 12/22] efi/cper: validate the remaining length before
 reading a section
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-12-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
 Hanjun Guo <guohanjun@huawei.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Ahmed Tiba <ahmed.tiba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
 acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-edac@vger.kernel.org, 
 linux-doc@vger.kernel.org, pawel.chmielewski@intel.com, 
 rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com, 
 Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com, 
 maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1255;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=Q9TZ1nGdK8WXRuGmRXA/p7AfVXpKxCY3nZdLrQ5YE+A=;
 b=M5q4r+kHSIbSCe9Cv6AUKwdZ6tJkDOPDBAK37SinspwTuFtFnFUiSA6+lKTmDqPGc6I8dcNTW
 nxSNjn7Syz5A0M1Q54+L9RyGN7Vhe7cbeuLbR8m/AclX+GemDXA8PtK
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cper_estatus_check() enters the section loop whenever any data remains.
When a malformed status block leaves fewer than sizeof(*gdata) trailing
bytes, acpi_hest_get_size() reads gdata->revision beyond the valid buffer
before the existing record-size check can reject it.

Require a complete generic data header before dereferencing the section.

Fixes: c4335fdd3822 ("ACPI: APEI: fix the wrong iteration of generic error status block")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708143557.91D601F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/firmware/efi/cper.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
index 13b3e72c3b62..118953d41cc2 100644
--- a/drivers/firmware/efi/cper.c
+++ b/drivers/firmware/efi/cper.c
@@ -793,6 +793,9 @@ int cper_estatus_check(const struct acpi_hest_generic_status *estatus)
 	apei_estatus_for_each_section(estatus, gdata) {
 		int record_size;
 
+		if (data_len < sizeof(*gdata))
+			return -EINVAL;
+
 		/*
 		 * The <acpi/ghes.h> helpers sum these as a signed int, so a
 		 * huge error_data_length wraps small rather than large and the

-- 
2.43.0


