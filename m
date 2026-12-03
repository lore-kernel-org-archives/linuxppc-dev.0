Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06240606A33E
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mq77vrSW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG5F6yjXz2xLs;
	Fri, 04 Dec 2026 00:42:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305329;
	cv=none; b=c1pmPq2Oc07WBYe7PLf+VLbae0HKoAFj8ymeD2kFGup5RdrUr1e65T1XxiCDozT28A+KrB0U4izJCqKGVQyTbNF8a7ODWMZQBLYsUUuZBZuPhXnCo7J1NEmX4lo6S+JQFffeWSRSJIDrXCk4BlaoDOedbo+48Am0w6dfnt6w9iBBfyr9iUzRaJD7HhRZSSLrXemU6vGyyMERe/1HAwQ/tV7+5B8LzAdrlrKKJPtDgG1CeijjZB9tdqyQBEBt1hypFryTWkVnhYDwQZwIinD1t5yKZgEthICL/B0dpo4HNbl3kz+vVHZsIKFEdn7tlgG/TXsn4qmpMcZXxC1BVDv/2w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305329; c=relaxed/relaxed;
	bh=WPD682wJaRAjAv9fRGJT1iiWtNRAbB2cKw2/CkCfeIo=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=cFzhOMhI/XiXgvDFN47WCDy3NFBy9hvy7RndRQfdqwEkPpWTYpvPUUvBuhfESg8eIOJ05cUMVTSeM4oUFibHc0ETFpytfpcytKjiq8I2CZtBTThCJr6iaXoYybwoQ5ne3nYQYxeNVMTs92O8ElyU7LPXwnFvpukvlxDLBpyswsie90bsr+O6sZNDspkG4OVon/313ckNyEjTOCwyLeV0M6mL/Kx16EuE6//1HGduOBpMOoSBucza7ObZJoHvDoWy5G6s0iNag8mIIbR50H4mJLzrz1ag/Qcul4GD3cR0Si5kqyx3ZX7Z63EoONU7kf/CvI78FMSisdo2TAQbhvm+ew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mq77vrSW; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mq77vrSW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG5F1CnHz2xLm
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:42:09 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 45B07497;
	Thu,  3 Dec 2026 05:41:35 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 67E823F7D8;
	Thu,  3 Dec 2026 05:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305298; bh=fHJWKvQLxI4LTMwFRqJHShofLPCAz6Q8KuvdSs4tvrA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mq77vrSWCn1oois3bqkwU3v4DEcl9yE47i3jS+IshALSrdQz/c/iNwFvU0+RK8Bw8
	 Vn1uG1gn1wtdWPD6mOl8EsybeMHVfsfq1ZYlNJVkt67Q51kVS9k8s6Fj8bfAryuSg6
	 +5C9QrfX5lWxIU/y0Swg1d4YWQzu5zlNKbw0obWE=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:16 +0000
Subject: [PATCH v8 11/22] ACPI: APEI: GHES: reset FRU metadata for each
 CPER section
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-11-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1273;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=fHJWKvQLxI4LTMwFRqJHShofLPCAz6Q8KuvdSs4tvrA=;
 b=W9guraVuJ3TD5dEfpkB3KqcLfhil/7vQ93BVYjzb83lXTZiRypgBga9dXjYIf7IaoWTaFCSFj
 nIcP9xLm3JPAmTVAmC/g5JtNQRtUsfdu09wuINciLHeoyf4j9HvwElz
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ghes_do_proc() initializes the FRU ID and text only once before walking
all sections in an error status block. A section without FRU validation
bits therefore inherits metadata from an earlier section and reports the
wrong FRU through the non-standard event tracepoint.

Reset both values at the start of every section before applying the
validation bits from the current section.

Fixes: 297b64c74385 ("ras: acpi / apei: generate trace event for unrecognized CPER section")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 94f539f5d676..84a8b7ee911f 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -998,6 +998,9 @@ static void ghes_do_proc(struct ghes *ghes,
 	apei_estatus_for_each_section(estatus, gdata) {
 		sec_type = (guid_t *)gdata->section_type;
 		sec_sev = ghes_severity(gdata->error_severity);
+		fru_id = &guid_null;
+		fru_text = "";
+
 		if (gdata->validation_bits & CPER_SEC_VALID_FRU_ID)
 			fru_id = (guid_t *)gdata->fru_id;
 

-- 
2.43.0


