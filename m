Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99C7606A684
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GWyCCY6K
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqWb14QyLz3bYG;
	Thu, 17 Dec 2026 11:18:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797466685;
	cv=none; b=eXY09QrxCGCTyPC7BRPv+FS3daeijXiuFwrrUVucbJbyv2afVJlV30eCIoMgpKVpGEH3M1o4A6YaFTmvWZ+t22GbwFlvdIwYUApC3IWop7BYOg1V2zB7/uwVAy0TghwBkTjI3+//Z/lveP9Pcb9Oq9iA6FPIEYTW2vqGR0JEEFvjAij3py/bL8BH821StZK5K3R1tSCxsqFRKx59qpFomFqNx3f+B5E7m0WHBRz/hzLEX4pYqam1+z7xJ57AV7LZBN0Rt7HwkeUANiOby1AqykgRaESmtk2tZxfDoHfNItAtMPSz4PAUUcjlX3a/UqdD9OP5okk9LoTQv6/7QlaeJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797466685; c=relaxed/relaxed;
	bh=Efqhq0xrYwejoHAAeSW57bTSIGT2S3VfcCBRu5I1CKg=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=aRcS9Z/2ms0I9pWHU/oB0jzDrNfOUega0rHmtG1ZxHFsftaC45Fp9m+i3PyzIehCmmb+AiDsuQ3i2PMlxj+fOMhzve2fN8mlgd6Ps6zqsNUm+6MwWdo3xadCXg/EqiTFlzgB4rbUtSq+wLaHZ5hKpF2c/poicdUfe9vouvHyC25upy55EnG2LnkvzQh2WNbqPrKEOHDPrbD7tuLY7dVKKnbRvoooH/BpHRQwGE+JQsp3oBwE1/nAg+RvZjqqFpWTmAz1uzMFt5mvNDnPNxGqModDFV60mo0vHII0rj0/MZNuAwm9G90k3yXXbh66OZeHZO8STztNFpkRVVcvpgpAcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GWyCCY6K; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=3ocojaw0kdhkoxqelamofvxkhdlldib.zljifkrummz-absifpqp.lwixyp.lod@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GWyCCY6K;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=3ocojaw0kdhkoxqelamofvxkhdlldib.zljifkrummz-absifpqp.lwixyp.lod@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com [IPv6:2607:f8b0:4864:20::1045])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqWb00Wfcz3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 11:18:03 +1100 (AEDT)
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b966ac19f5so167626a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797466681; x=1798071481; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Efqhq0xrYwejoHAAeSW57bTSIGT2S3VfcCBRu5I1CKg=;
        b=GWyCCY6KV1l0xr2IW1HvCDyOvQJZahTvo6MFw+vJz+9seIVQapWrW2uPgN7atAw17h
         c8819CbzCkvWNIAsvd5SDkPrn+ETe7YBFOXIZdoNusn3c3MARTfbFn2BQLDfDqYfKm5f
         O3BgKHj5YpNehc96o5uw2shg/R+poFgf0j//yxX1VUrpvn4UnaA9zDj8OweZ/lY75CA1
         S/1FxtAPG+J0B1iSY5p/VQJ2J/aHZcqqbC3jf4AW0g9rZ+GxKha/1Hn1H4RhAIQfSMia
         eUdQ2OOYuB4YJiE/qLBPd3OWa23/YVRcUOkSPEKq5Ckfx4eEQW9iqMKIPGMRUN95bfAG
         NWlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466681; x=1798071481;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Efqhq0xrYwejoHAAeSW57bTSIGT2S3VfcCBRu5I1CKg=;
        b=TxPV+Z7BHQCM0kpcelFHVY9I9gElSY+NTkDprWmqo00JWspNXfLmnZVSH2SJsjbm36
         R6ygRZPZxHbD15ctEofINynYrnB2qDHKUU/OfgG/UN+SEZJneGW/HSEuqRMRUnXFSDel
         QmLrzZzikXnx8+ZHPxnS5ffIoXmeJqlWm9wL1ycIcQAgV5XIFprm5YORlCUi6MkoOtJA
         3g78Zo2u3Xe2KqsEScE0/lmm0LIsdx6Pak7SX+WXiRtrikliD/s5iRrzZYOXVWiZaQaP
         XZuwDow2GP5ws3SvIBiRF6dmNgs/2A4PEHYEB/C92LOGG7o3q14IRuBbmPD4GvjcVJLg
         kw7A==
X-Forwarded-Encrypted: i=1; AL+hErH2mg/2vQ5h13/FGxC8s5EFMYEjUTiFc4m6NbQwYP8Gbq24VsJCPTi7wUR9AU3G9j8mKvsJX4NpThmtvc0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFiWm+9U/pR0Tp4bkKfRRcOQnmrUayB7vG65SQ9JsKZknF3lFz1
	B4TytVLTILtg1UsynzgP6aWA3SQxqG3VbIfrtgCGdl878pUs/0qP8eR+ID1LhzRj9KWUlmcr1RY
	/V6dr86cXmIX0eDNPRSK45wLvn0vcAgyCXw==
X-Received: from pjvf4.prod.google.com ([2002:a17:90a:da84:b0:3b3:e838:829d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5547:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b95e36c078mr1030251a91.17.1797466680615;
 Wed, 16 Dec 2026 16:18:00 -0800 (PST)
Date: Thu, 17 Dec 2026 00:18:00 +0000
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
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217001759.1638165-2-rathodpriyank@google.com>
Subject: [PATCH v3] PCI/DPC: Avoid NULL pointer dereference if Root Port has
 no subordinate bus
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Lukas Wunner <lukas@wunner.de>
Cc: linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
whether the TLP log was captured in Flit mode.  A Root Port may have no
subordinate bus, e.g. when bus number allocation failed during
enumeration, in which case an RP PIO error dereferences a NULL pointer.

- Skip reading and printing the RP PIO TLP log when pdev->subordinate is
  NULL, while still logging the RP PIO ImpSpec Log and clearing
  PCI_EXP_DPC_RP_PIO_STATUS.

Fixes: 7e077e6707b3 ("PCI/ERR: Handle TLP Log in Flit mode")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v3:
- Guard only pcie_read_tlp_log() and pcie_print_tlp_log() with
  if (pdev->subordinate) so PCI_EXP_DPC_RP_PIO_IMPSPEC_LOG is still
  logged when present.
- Link to v2: https://lore.kernel.org/linux-pci/20261216182630.3258667-2-rathodpriyank@google.com/

Changes in v2:
- Skip reading and printing the RP PIO TLP log silently when
  pdev->subordinate is NULL instead of assuming non-Flit mode, per
  Lukas Wunner and Ilpo Jarvinen.
- Link to v1: https://lore.kernel.org/linux-pci/20261216040921.1060098-2-rathodpriyank@google.com/

 drivers/pci/pcie/dpc.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..999f8f861134 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -207,12 +207,14 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 
 	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG)
 		goto clear_status;
-	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
-			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,
-			  dpc_tlp_log_len(pdev),
-			  pdev->subordinate->flit_mode,
-			  &tlp_log);
-	pcie_print_tlp_log(pdev, &tlp_log, KERN_ERR, dev_fmt(""));
+	if (pdev->subordinate) {
+		pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
+				  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,
+				  dpc_tlp_log_len(pdev),
+				  pdev->subordinate->flit_mode,
+				  &tlp_log);
+		pcie_print_tlp_log(pdev, &tlp_log, KERN_ERR, dev_fmt(""));
+	}
 
 	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG + 1)
 		goto clear_status;

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

