Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3281606A338
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=boHuoqOG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4s1T3cz2yCS;
	Fri, 04 Dec 2026 00:41:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305309;
	cv=none; b=Kqdlue26fMnYbi4s74KJFxg2GAJ2pzq+cHPV5RVtEqMTrciWTwD1WYiX7zBlt+apqKsK7PMjVWIPfQDtfCVP936hIeNjeOJtaKucnDpmXKLJUnhqVFZXA0f6BmJU3EpwoWiFLjBw+aqM9iHlwv9PIAYalP4d3PiDzt41IqlYss4O+lHr72ajrTGjOa3dWnpxJ0uMAPMu7mJ0+OkbVek2U7SfIf6nDUIK2sa4vlnRJS5nIyqYFkD/ufpIjPpL/llUbMNRHrtwKzS2C8TjdQ96mLfda7r49drX+vr8dxw6WkUrSNRsLJRVIZZ1Iii7AJ2avm0YHf6pFCf4rWSNIgjOiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305309; c=relaxed/relaxed;
	bh=cMqVqyoTPOSjUBM/EJoBiZ/y1ZVv6iSONbzGBQjxlwM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=OMVlRg2gprTAmc2t5p3pAKb45uwPezUO2v1wWd1Vr0mOf3kcoK4G3uNuvHXozNzupU8ZKtMEZC2R7FpK7SrRDSb7ny3LupPQoXOWMeJG3+B3xZaaDyRpDgWW7jOLFd1z5WsS01ZdEXWaQK44cQVcQEhTK3yWpLZO/N+CONhqw+m/t47KLxjGWuzG+ekrzteUQNQACt/DM0MCDfy46ndJ5Niggb3eYrOx9pQ58iQju/HBVBa179V906CJuNqLRVXDxKE8Wak0nAUwT37aSuvGiQHnJn1LnMH76V1qLh1NUAOqM8zOy5LcBEHOMet9Q9y2VAfQreb012ucNyMUlp+Y6Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=boHuoqOG; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=boHuoqOG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4r2PxXz2y2L
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:41:48 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A2171682;
	Thu,  3 Dec 2026 05:41:14 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 768243F7D8;
	Thu,  3 Dec 2026 05:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305277; bh=tz2Mx0w0DvwU0ZojoaADaemIuXVVwgWXtvX7gR2q9bA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=boHuoqOG3gy75abqNpTuMxhQpnGHoiLRZ+6t89LwlQ+zN/QBC3fcF2W0lhublKAfk
	 yDvkcrLyMnnbn6pLabzd6P3hUrhnUmPS46jdFpmv440c1538udaatWjfZ5eT599yFm
	 UhW70/xvI23LBNlpPuQj9S5OtpZz+VAWcEfCYif8=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:13 +0000
Subject: [PATCH v8 08/22] efi/cper: include architecture ACPI declarations
 directly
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-8-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1069;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=tz2Mx0w0DvwU0ZojoaADaemIuXVVwgWXtvX7gR2q9bA=;
 b=ES5IrT0ZeF8BVpw/IT9dsrnzaB66D2aLz8en5WF/fqFW09kZt8S9IYZ8QUwG3XwFNThl8ny+W
 KZQ9ZylCLzpAO7j2l8KeeJJ8VISLzwV85hGb4K5ym9XZ5br2pP+Pkhl
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cper-x86.c calls arch_apei_report_x86_error(), whose declaration is
provided by asm/acpi.h. The declaration is currently available only through
an indirect include when ACPI is enabled, which breaks configurations that
build the CPER decoder without ACPI.

Include asm/acpi.h directly so the dependency is explicit and the decoder
also builds in ACPI-disabled configurations.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/patchset/20260708-topics-ahmtib01-ras_ffh_arm_internal_review-v7-0-8b3a85216cef%40arm.com?part=7
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/firmware/efi/cper-x86.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/efi/cper-x86.c b/drivers/firmware/efi/cper-x86.c
index 3949d7b5e808..aa9388284e65 100644
--- a/drivers/firmware/efi/cper-x86.c
+++ b/drivers/firmware/efi/cper-x86.c
@@ -3,6 +3,7 @@
 
 #include <linux/cper.h>
 #include <linux/acpi.h>
+#include <asm/acpi.h>
 
 /*
  * We don't need a "CPER_IA" prefix since these are all locally defined.

-- 
2.43.0


