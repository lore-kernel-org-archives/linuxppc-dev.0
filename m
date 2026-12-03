Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08B2606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 18:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pf9HynZZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgNwh2P27z2xf8;
	Fri, 04 Dec 2026 05:50:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c001::2" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796323812;
	cv=pass; b=UEaLvBfrZScHq58YIGQ/k4+vuceIPk68SNDDHcj1vsTJNYN9WD6/k13OmD9hTb9Ue6KfJhyTR50BXqdOg6x+SMsftSkyHDxTVQEkk2L91DGkdXLE3Ch/cXAcHjZC5XP3bqRXfJGkT3c7phhSPOr3FZxqLe7xqcT6Eqvw0p/i5I0lNPpcUcORhOhul5K/ccogGrCG3rQB5iQFjIqDus9eT5d8ZKuvITGJspQpFiRyr2Iny/pXG66qlKIQfzVjPG6AAKs9rrJTAF7psispiUtdZPp4PIxojlfrKzCipViyPbekR9/home9qtHyvEe3HlMsz2knjTDesWLd9WvEFAlptQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796323812; c=relaxed/relaxed;
	bh=pIDoLcJprPjJqqqfoOI2xKoH+eU+TZ9fzAH2PF6rkSs=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:CC; b=RS48iFM/Fdx3LJfl3UwDlTqeJqBK9+IVDgyYLN+YKbv4OJkukH7TsJVYEfmFt1Reyua5UW2IgQKs3bERh7kCqB1aXS9dTevXoQ14asoc2bsxrvuMCIduqOCgb68U5e4reITTJ/SXrWP1cqYivmZoXrbjYkG7nH1jR9oxeydl+RfMQ/RZR49aVwOx5g41LbYi4MehtIaVdRNikvWFud16axee5mJxTt/VuYJMYzL24s8qPO3qHmN5tUVq8t4mPqxIgnjsj3UVOgs9osrApFjVxVsOAmbz0UA91Zciq3ihbb+in06fNVqNqUu9RxOBrq9+K71MWyC/Dzqg6MxwJNWfAw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pf9HynZZ; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c001::2; helo=sj2pr03cu001.outbound.protection.outlook.com; envelope-from=mario.limonciello@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pf9HynZZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c001::2; helo=sj2pr03cu001.outbound.protection.outlook.com; envelope-from=mario.limonciello@amd.com; receiver=lists.ozlabs.org)
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazlp170120002.outbound.protection.outlook.com [IPv6:2a01:111:f403:c001::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgNwf4Vkfz2xLs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 05:50:10 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZyLR9YGe9rQeNWqgotwcPkFBtwYJzaWQ7pMyXwZNDWxHtQe0mr5fSDQhvr4MPqO70tS7iXa/0P5U6nzAudIIP1Ulo5DgRBELLWj6fU1BOrDhNrupGyx37Fnnv4oD0F3gE3LD+VwajztDgWl1eXTghh0DSz2DA8NclvpOndHTC0AiRSFcXtWssVcoyFwe+qUOFjqC+fK8ZPR9/lRIObf9szlZNCQkxORfI7Up5DjOM2sYfE9VYGxr/XTF8YF8Qc1Ay9uorev+w5+pnqmxBqh9cvvCFUJP3OEmLQD9Gg8S3B/9nedSZkXWSglvj2bOXdEBd6GIOcV8l12tBvT/bD4Isg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pIDoLcJprPjJqqqfoOI2xKoH+eU+TZ9fzAH2PF6rkSs=;
 b=wRbehz93VSVKAQ/+23sz0zVyHQamh5knbC0sJyMAC9wkzoDGOGXGu4MQx5eOWdzOle/Fp7r8YNqy8WE5UIBMo2ljozoUhMqwFLnUm0+HwLOAIYIm8kqxEtVwjkViSKlt4CetlxWaCGTE0oRmIRpgdhqMoz/70aP/f4z4d1JBPJXVnYRXXBaxmrdYU0/vH2VJD0ciulX2++3CdEWizpIWukklXLgFB5/IvIYg8sZfwEXVKrt3tHtS7EFZNTMpVNPWIAjS4EBYqMQL++RTgygYjfdVPGDkLOA01WKU5WVInKbpnZQPxyV7uz6ZeLoXR9Vd9QOrXHCWNhhCO/psgsonxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pIDoLcJprPjJqqqfoOI2xKoH+eU+TZ9fzAH2PF6rkSs=;
 b=Pf9HynZZD62Bh3pnsBcYnunzLr/6m97wkM2JXu9f7nVaoqEw6ojJ6wMs4eWtuTotM7I/HuWYVJcpQhd/8g0JmqfJ8QOUAQnZR/jp0X0L9E+yUrkiYYA3W8qXEhWkgWroxxkJGgFO8tea+uJox1UKgdpCUWleEHGTHTKsYKJaeJI=
Received: from SJ0PR13CA0076.namprd13.prod.outlook.com (2603:10b6:a03:2c4::21)
 by CH0PR12MB8463.namprd12.prod.outlook.com (2603:10b6:610:187::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:49:47 +0000
Received: from SJ1PEPF000026CA.namprd04.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::41) by SJ0PR13CA0076.outlook.office365.com
 (2603:10b6:a03:2c4::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Thu, 3
 Dec 2026 18:49:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000026CA.mail.protection.outlook.com (10.167.244.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 18:49:47 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 12:49:44 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Thu, 3 Dec 2026 12:49:33 -0600
Subject: [PATCH] PCI/DPC: Use DPC if platform grants DPC control but not
 AER control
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
Message-ID: <20261203-superm1-pci-dpc-v1-1-6e5dcd5b5fe9@amd.com>
X-B4-Tracking: v=1; b=H4sIALy5EWsC/yXMQQqDMBBA0avIrDuQRFKoVykudDLaKZiGTBVBv
 LtRl2/x/wbKWVihqTbIvIjKLxbYRwX06eLIKKEYnHFP60yNOifOk8VEgiEReuu7/hXqwXmCUqX
 Mg6zX8d3e1rn/Mv3PDez7AcSqhztzAAAA
X-Change-ID: 20261203-superm1-pci-dpc-515ab9d3f25c
To: Sourabh Jain <sourabhjain@linux.ibm.com>, Oliver O'Halloran
	<oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, "Kuppuswamy
 Sathyanarayanan" <sathyanarayanan.kuppuswamy@linux.intel.com>
CC: <linuxppc-dev@lists.ozlabs.org>, <linux-pci@vger.kernel.org>, "Mario
 Limonciello" <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026CA:EE_|CH0PR12MB8463:EE_
X-MS-Office365-Filtering-Correlation-Id: 7249cb58-fdd5-4181-e26b-08df516e3429
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	j96cecMvDdmm0OAe3cBu6vcugflj1qAI9J2Q3GhfDN5l8Mjb7BJXldxpBhIOwNxXkksniR+t/zJQ6XcUFUitua3a69dLhg18/vZiHEbhmMzP4vvFxe5hoPIpr/vdsLUHA3G1i1N97Kmy/iu1R5IjSXTxreBGxr4+FFdvuOrvkdBQFr5nWF1jV5vWV/pokZ8QOCr5QuAJH2FLFOukhR8qtxhXTbxUwi6u9oC7qw3jxdTNA3/WwxDTuZMGpuxMwZWZHk8BVenqzHQHeSepeK14mVNtS0dZ/iSBDTKZOUUOjmHrKSwOt5Ma09uYgrYGAauXUHwc6zKgRTPQTAhc8en0nYLlBjbq7sukiGyr6hcZK8ak251i/GODrql3izJfxkWSuUtos1yIh0s2FkecvtUGHTDlITmCvxH1A6mLu2DkNJes/745QfLIn+3r8nOuhI/iZmQchnLACxhDTN9+7ebpz+6RAo1K2iZrT1dTsptMYywZXxRF81oALfKb18J85f6shH+vxRkjCWfbb9VDZBPP6rIbEX2FU+MMb/SRcVG0uIqHIenAGH8KZstUD2fI2CGonqt9wxBqgBW0+wUuFFzaOkzNSIscD9qqP49mY9PKUgrk0lksYsSWQOPcDWtDGUu2zITuPs71+URe60Sd6SBDnTyCyBJnojKb8BWKLIcj5iCzlwFSLw6jMoT8bVaQ+4pTtEy+UcPfPVTOW5wJ1RsnEQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	w1gg26FrZPKirujg1a2prqBiGMPywHUSSd632+O2hygEN1v651RhfQlIlfJFvOrV7OC1AoElt2FvblyboDa69osYrFGdAvoVA8wmTFrZevXxn9qwXdC1IyisM0t3XDLp0YeV0lBzPyKoiTyb7WIU7ikJA/HAgHyjhS4koCJnnQU1VTPp5v5DEhvAeJ2rC+gjrDUGEqXBYwOKXcado96hTHTae9tmGpeQ9OvuenmanrtpABUe5ji6trHHAXZwO5fUkMMnxFc8pqcFS1Momc29TFXnbGsL1YbReYyOLUtBUCRHTZqm30RVnlWTlxeiLGMsvJDKSRj/uDV+PRp+1ir8gP32+gUjzpZqmUNFYd3PLmNb2kjpLo7eoW+nuKc9+I0TO7skLhR5PWntbLzZaSDSVoHKQWp76DVzANJ5oqGTZON989VfuFYzMqQYo+aAGuuU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:49:47.2031
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7249cb58-fdd5-4181-e26b-08df516e3429
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026CA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8463
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCIe r7.0, sec 6.2.11, "Implementation Note: Determination of DPC Control",
recommends that operating systems link control of DPC to control of AER.
Accordingly, since commit eed85ff4c0da ("PCI/DPC: Enable DPC only if AER
is available"), the DPC driver only binds to a Port if the OS controls AER
or the user specified "pcie_ports=dpc-native".

At the time, Linux did not negotiate DPC control with the platform at all.
Commit ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR)
support") added a request for DPC control via _OSC, independent of AER
control, and recorded the result in host->native_dpc.  But it didn't
update portdrv or the DPC driver to use host->native_dpc, so if the
platform grants DPC control while retaining AER control, we own DPC but
never use it.  Nobody enables DPC, and errors below the Port are not
contained.

Some platforms grant DPC control without AER control and have no HEST or
other firmware-first error handling, e.g.:

  acpi PNP0A08:00: _OSC: platform does not support [SHPCHotplug AER]
  acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability LTR DPC]
  acpi PNP0A08:00: OS native features: SHPCHotplug- PCIeHotplug+ PME+ AER- DPC+ LTR+

Treat a platform grant of DPC control like "pcie_ports=dpc-native" and use
DPC if host->native_dpc is set, even if the OS doesn't control AER.

When handling a DPC event, the DPC driver reads and clears AER status in the
DPC Port.  That's the same thing we already do in the EDR path, where
firmware has retained control of both AER and DPC, so it's not a new
intrusion on firmware-owned AER registers.

This has no effect on non-ACPI systems, where native_aer and native_dpc are
both initialized from the same default.

Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support")
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/pci/pcie/dpc.c     | 4 +++-
 drivers/pci/pcie/portdrv.c | 6 +++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 2b779bd1d861b..8218e57ca861d 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -473,11 +473,13 @@ static void dpc_disable(struct pcie_device *dev)
 static int dpc_probe(struct pcie_device *dev)
 {
 	struct pci_dev *pdev = dev->port;
+	struct pci_host_bridge *host = pci_find_host_bridge(pdev->bus);
 	struct device *device = &dev->device;
 	int status;
 	u16 cap;
 
-	if (!pcie_aer_is_native(pdev) && !pcie_ports_dpc_native)
+	if (!pcie_aer_is_native(pdev) && !host->native_dpc &&
+	    !pcie_ports_dpc_native)
 		return -ENOTSUPP;
 
 	status = devm_request_threaded_irq(device, dev->irq, dpc_irq,
diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index 32fc623dd4108..ffd695f8aff9a 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -259,12 +259,12 @@ static int get_port_device_capability(struct pci_dev *dev)
 	}
 
 	/*
-	 * With dpc-native, allow Linux to use DPC even if it doesn't have
-	 * permission to use AER.
+	 * Use DPC if we control AER, if the platform granted us control of
+	 * DPC, or if the user specified "pcie_ports=dpc-native".
 	 */
 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC) &&
 	    pci_aer_available() &&
-	    (pcie_ports_dpc_native || host->native_aer))
+	    (pcie_ports_dpc_native || host->native_aer || host->native_dpc))
 		services |= PCIE_PORT_SERVICE_DPC;
 
 	/* Enable bandwidth control if more than one speed is supported. */

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-superm1-pci-dpc-515ab9d3f25c

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>


