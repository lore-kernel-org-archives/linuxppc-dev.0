Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD673606A33B
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vtdEt2f/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG3s3MBbz2xLm;
	Fri, 04 Dec 2026 00:40:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305257;
	cv=none; b=OjWw7fhaoOOhgQ0cvIO3piRCfpYQhGt4VFNCAO+3bhMfZkJ84Qu5Ivv+4G8iJF4yVnvh1wfp7kZnsRLkrRhAFhAwdMova/JYZcTc8uhfd8GYbbWRf8ADReFxtyDFARW88rRvpvj6/lQlMvCtfkBW0Y+Y2X+w4apEPZyq4CJp3TGS74m3Ye6eoGA1iJrRZyUZakNMjkTR25QICxL6Kdzhc/YkZqT/3pbyX8xq0KgBCZVh+DamVNj/c8NTFfAwXjFU7h42CPyoorbY1iT/sAeqLl8O7lNwp3xgwHXS2JdxKgzrkx8DFAHIv3Gk2Bb1xPSPEmR2LxrQr2nfzPE3ogqiRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305257; c=relaxed/relaxed;
	bh=dGh78RKLmi8RbEAHquSgrnPjLYsk+/HAD0xmRtzIorg=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=Y8tbyofF+SY9U77wa0dCro0egp9Ra+7ZK30bYlK6kg+4t5mB/U8n/AXeL7kMY37Cpp3ZxcdiHOvPmKNev9ipxRGtl/NqFAItJFD3eUb6OPdw1/m/GSl8pNcoM1lB/Y7wZJaUgwHsv9w0x4FPLCGfnjv1HUUipdkO33uPHALqYyWDgoih6mHZo4GSjnn5rb6VJBep/XUFOtlF2RS63KDen1+6QQUZUxLd6wu2u8GiwaRRTGaRmiLcCCnPrh7GyfwGe61Yy3LKWmpaubTOX3duAeoA5zgkM9xxDxfrn11UJZnCvrnLTj4ph7IP9bxl6M3Y1YXyKGH7ruKTfVZrnK8GIA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vtdEt2f/; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vtdEt2f/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG3q27P8z2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:40:53 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 077CC497;
	Thu,  3 Dec 2026 05:40:18 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 393133F7D8;
	Thu,  3 Dec 2026 05:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305220; bh=hc2/2E1ilo15v6Cv3kck0I5ts1yCgSyLjCz+kY0hhb8=;
	h=From:Subject:Date:To:Cc:From;
	b=vtdEt2f/d5mdCE3Qx9vpXB3IgusrfV0fyim3iYIAStTaRy5GSW5yLScC7ztxVBEzX
	 WSBXoVFvPU8mQQ57b1NgK6pKnJ4qnxogSrJDyt0CI1wpd2zkxwvvldF+vkEjiUuE6x
	 FAq3NNouNSUkOM3LhfwdYo6sTKlkbmYbH5G14CkQ=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Subject: [PATCH v8 00/22] ACPI: APEI: share GHES CPER helpers and add DT
 FFH provider
Date: Thu, 03 Dec 2026 13:40:05 +0000
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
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
X-B4-Tracking: v=1; b=H4sIADVxEWsC/5XR22qEMBCA4VdZct1IZszJvep7lCI51kBXl0Rsy
 +K7Ny4U66WXE8j3h8yDlJBTKOR6eZAcllTSNNZBv1yIG8z4EWjydSbIUDJERufpnlyhZrjNyTK
 g2ZQ+xqE3+dancQ55NJ/9JoUvaqP3TkWnnLGkivccYvp+1t7e6zykMk/55xlfYDvdOgIQFABqL
 hrQwAE6Clsw+KY2zWtNNW66kY1Y8O/a+ectSBltuYoGvWoF2KPMd1mAPifzKnOUnZZKWCPhKIt
 /MnbnZFFlDEww5muA41GWuyxBnZNllTuIqi5AcWPYUVa7rNjJ31BV1rY1WiBIF+Iur+v6C9Dq6
 OmDAgAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=4377;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=hc2/2E1ilo15v6Cv3kck0I5ts1yCgSyLjCz+kY0hhb8=;
 b=kltb+vqxbvR/VnILY0j6rbxEdlzCvwMDpCuC8l7LY5nItAhVlv0mDhUqeE5edfmh8XosW30Vc
 oiavTp+WeatBEBl4INnlPrcohbjs/yY/roEscvxJEJXQgxcHPug4sNf
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v8 of the GHES refactor series, rebased onto v7.4-rc5.

The rebase incorporates the relevant fixes already present in v7.4-rc5.
Separate preparatory patches address the remaining findings reported by
Sashiko. These functional fixes are kept separate from the mechanical
GHES CPER helper movements to simplify review.

Changes in v8:
- Rebase the series onto v7.4-rc5.
- Retain the relevant fixes that landed upstream after v7.
- Add separate preparatory patches for the remaining Sashiko findings.
- Wait for RCU readers before unmapping GHES error status registers.
- Avoid traversing the GHES device list from the EDAC driver.
- Track the error status pool allocation size used for queued records.
- Drain deferred IRQ work before releasing a GHES source.
- Apply GHESv2 read-acknowledge masks without an additional shift.
- Revalidate the error status length after copying the complete record.
- Free an error status cache entry when no cache slot can be selected.
- Include architecture ACPI declarations directly from efi/cper.
- Permit multiple users to extend the shared error status pool.
- Keep task-work allocations valid until error reporting completes.
- Reset FRU metadata for every CPER section.
- Validate the remaining length before reading a CPER section.
- Keep the original GHES CPER helper movement patches mechanical.

Link to v7: https://lore.kernel.org/r/20260708-topics-ahmtib01-ras_ffh_arm_internal_review-v7-0-8b3a85216cef@arm.com

---
Ahmed Tiba (22):
      ACPI: APEI: GHES: wait for RCU readers before unmapping
      EDAC: ghes: avoid traversing the GHES device list
      ACPI: APEI: GHES: track error status pool allocation size
      ACPI: APEI: GHES: drain deferred work before freeing a source
      ACPI: APEI: GHES: apply read-acknowledge masks directly
      ACPI: APEI: GHES: revalidate the error status length after copying
      ACPI: APEI: GHES: free an estatus cache entry when no slot is found
      efi/cper: include architecture ACPI declarations directly
      ACPI: APEI: GHES: allow the error status pool to be extended
      ACPI: APEI: GHES: keep task work valid through error reporting
      ACPI: APEI: GHES: reset FRU metadata for each CPER section
      efi/cper: validate the remaining length before reading a section
      ACPI: APEI: GHES: share macros via a private header
      ACPI: APEI: GHES: move CPER read helpers
      ACPI: APEI: GHES: move GHESv2 ack and alloc helpers
      ACPI: APEI: GHES: move estatus cache helpers
      ACPI: APEI: GHES: move vendor record helpers
      ACPI: APEI: GHES: move CXL CPER helpers
      ACPI: APEI: introduce GHES CPER helper configuration
      ACPI: APEI: share GHES CPER helpers
      dt-bindings: firmware: add arm,ras-cper
      RAS: add firmware-first CPER provider

 Documentation/admin-guide/RAS/main.rst             |   15 +
 .../devicetree/bindings/firmware/arm,ras-cper.yaml |   52 +
 MAINTAINERS                                        |    6 +
 drivers/Makefile                                   |    2 +
 drivers/acpi/Kconfig                               |    9 +
 drivers/acpi/acpi_extlog.c                         |    7 +-
 drivers/acpi/apei/Kconfig                          |    2 +
 drivers/acpi/apei/Makefile                         |    1 -
 drivers/acpi/apei/ghes.c                           | 1129 +------------------
 drivers/acpi/apei/ghes_cper.c                      | 1159 ++++++++++++++++++++
 drivers/edac/ghes_edac.c                           |   38 +-
 drivers/firmware/efi/cper-x86.c                    |    1 +
 drivers/firmware/efi/cper.c                        |    3 +
 drivers/pci/pcie/aer.c                             |    4 +-
 drivers/ras/Kconfig                                |   13 +
 drivers/ras/Makefile                               |    1 +
 drivers/ras/cper-esource.c                         |  356 ++++++
 include/acpi/ghes.h                                |   11 +-
 include/acpi/ghes_cper.h                           |  154 +++
 include/cxl/event.h                                |    4 +-
 20 files changed, 1825 insertions(+), 1142 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260220-topics-ahmtib01-ras_ffh_arm_internal_review-bfddc7fc7cab

Best regards,
-- 
Ahmed Tiba <ahmed.tiba@arm.com>


