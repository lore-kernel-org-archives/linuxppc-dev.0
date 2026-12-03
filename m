Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D33606A338
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hrd5hCHk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4K2FjVz2xLF;
	Fri, 04 Dec 2026 00:41:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305281;
	cv=none; b=eP3p7dgyuMcBkkXi054Krdh7JC62KtD3RnNPVlYq3swxvI1/IzjKnYFp4EIkgAHX7r5uAB1xO48MIhq5sYZgZRYoD9DcwlZ/KXzhSVlwIH2ykI7hrVq0a7240X2CzJkkOYju0PHHK+OWBrq3+VtRgBeE/GcAZLbDRmllj3Z8QxHJoAWd+mL/4NDtfyhVMw/OdEnO13mROyT4HS6T+ebg0MKTJMYFdiqJZ0zCfZEzF33HDti4PlePOMm69rcgb3UYiX0UVWYwIdP7JCw/lmTu7F4wWd2O6AdTdM37K7hhZxduDStVB0ZCoobizjE0vPINb5mCWdSNPXX9wUXpT8jcRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305281; c=relaxed/relaxed;
	bh=X9jY83cxhGluqNphhQrvGUVEUcbv5JHTCRCvtxwAvMk=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=CWmaXl40LZJ7kcmrr/ck7+DqJsuRt+QDLX7qsmSu85QG3BHf3LITuiPsx7aWplPbrwjPAJn0Q87DM3IeCeoyFTvOHmYynmFvUYPOub+aBKWkYkmgf4OjKozsTp4OIcmYRIICXHE7LSQ9sr6W9w7bbsiTHYUD4Agf9xSq2/YfWf9qyFaZkhyqtJ3xLS7o21nfrk3D2hOUu5hIlkWgmN+r+lpqvLeW1qKQfWNPQhLXhLTt8+jvhd7DV4yH6022NBWyp3jyZSSNr5tlODwnvRNF5qGNRFYJh/llpkqZfMatqCjo2FccVx6MX9cfXk0LS1mJULteXtM4zvgBmR5aIUK+xQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hrd5hCHk; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hrd5hCHk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4J2zt2z2yRn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:41:20 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5071D176A;
	Thu,  3 Dec 2026 05:40:46 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 70DBB3F7D8;
	Thu,  3 Dec 2026 05:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305249; bh=UQc/HhMyQtWLnxTT3uvk+Cr8pS5z2Iu26GfmDg28U0Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hrd5hCHknhoEMysgtR7QANkXKlaHp5CoKFoSZFGF3kbpya3GRFrL/rhysO/oifOgX
	 AIaU+dvP9WnBSRnytSzFErZDMkDll19gdqnW4fcxM8unQqnSQu2QmeUiPfceZElCBS
	 dGnfO/S/EHaE7AVSS4W+qoAsBcSMZHCrgM3Pychk=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:09 +0000
Subject: [PATCH v8 04/22] ACPI: APEI: GHES: drain deferred work before
 freeing a source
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-4-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=990;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=UQc/HhMyQtWLnxTT3uvk+Cr8pS5z2Iu26GfmDg28U0Y=;
 b=V6+9RBoIeDqef6moxTzul/WiUJBfuyvPhsp/CWUocbw6ZPmInJoweHx6hbWqdKYcfBoWGwtQb
 3BxvvHUuy/UAQAEQGO+8V9oqYOC5v6qMlPC0qdJvr9x6gzvZJTn0oMy
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Queued error status nodes retain a pointer to their struct ghes so that
ghes_proc_in_irq() can process the record later. Device removal stops new
notifications, but it can free that source while previously queued IRQ
work still holds the pointer.

Drain the global IRQ work after unregistering the notification source and
before releasing the GHES resources.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260617140908.9FEA81F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 03eee0b2500e..dd3a698990e2 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -1926,6 +1926,7 @@ static void ghes_remove(struct platform_device *ghes_dev)
 		break;
 	}
 
+	irq_work_sync(&ghes_proc_irq_work);
 	ghes_fini(ghes);
 
 	mutex_lock(&ghes_devs_mutex);

-- 
2.43.0


