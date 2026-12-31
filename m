Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A71606A68A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 19:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vnpo/dVk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0cF4384tz30MY;
	Fri, 01 Jan 2027 06:19:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::447"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798744744;
	cv=none; b=GtmIQ8UkRc4OJK8kSIV6rwvakScklNcR5EaAa9x4CjB2aOEBSyrrPil0+vdTVRYt1VtMnlffzHEpCVhq8kQfixPChR57fp6gi2Q16EQ/HIXFCcl4PgWoEDW8cjF1HwqdpUkvenWadri4z6nvGqIezDFC9848eUc9/Ab7koKQGC2rHMvzgmYZPaD7nfQ1QD0eOSchmJ2ndS2ijcDGacq4xK61CLSa7Ok58+FnA/fIsk0d4TNs3NV/tH7ZveFwpXEIusgpQgFNsGxszmS3Z5dOz7/7KFO//dbm5M5R0WQJCNDCtplYqUwkxtgH9ZGIbaiL3UQkXSu3FEHTSOkqxMZedA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798744744; c=relaxed/relaxed;
	bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=LIO9OqSGNgGT8+zIWfgdlylKPLRiKC/R7PhI8wJShj059sF8c3QkFBppJaA2/sBSBKhs3lXK3E9Ljep2SqJ9s+1Yz5VBBWzFGOyHBgZqTmwy3GAi636C5TIbH/JbtFiTsr7qAwY8bYByYEYTeoApbAw4f/CmjbIOOA4aY/qzq3rG53mTl10yiF4tw3xZtghr+nNO02uTdcFMYuRJ1Es3Sl0NfVvRXCeEd9mwoTp01GefWVSid3CzXwqh7/ipkdQ0Q223oARmidssju8ZEE57PXSc7d/EJz0nmcFZResrXzxfQBpx7YNW0b9bNHShi0hW5/vfR5RodvQ9Yj45SZsqDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vnpo/dVk; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::447; helo=mail-pf1-x447.google.com; envelope-from=3o6o2aw0kddqhqjxetfhyoqdaweewbu.secbydknffs-tulbyiji.epbqri.ehw@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vnpo/dVk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::447; helo=mail-pf1-x447.google.com; envelope-from=3o6o2aw0kddqhqjxetfhyoqdaweewbu.secbydknffs-tulbyiji.epbqri.ehw@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x447.google.com (mail-pf1-x447.google.com [IPv6:2607:f8b0:4864:20::447])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0cF240JRz2yLY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 06:19:01 +1100 (AEDT)
Received: by mail-pf1-x447.google.com with SMTP id d2e1a72fcca58-8f24493769eso4231908b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 11:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744740; x=1799349540; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
        b=Vnpo/dVkmbjDjHExQ/cZMYO0J/SQtrU3jAfOeFfGOC7s6y3QRS1TknRCQtZwctQKA/
         tQqvzWzK3OQP989DWwBUpAsJ7qq60z0Tb0ldWW6vBGDHGSyJjmfgnk3Cy4r2yw4H0Mcu
         R0rQuvgrgv2pS5Soz9J2EMFKs5J3DcvAGRboP0VytYP7yZcZlObNoJxEQtmSTFOz5jfr
         5QqV3dRKcay2m60mSGwRUToxNxvhhoqKo+BCXTeM79DhTg51zswHx9knShBIyMF7c2qE
         tbk9oJ/L9YCOc71qeW9xpruCCroygs3BMIEZYoBJUaupiz1u6RVC0sr90Qfk45PfJyAJ
         Yxig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744740; x=1799349540;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
        b=C3jJlu5HHCeiE6CoF3qvHVrl7+4HIHKSkW6r/RulPLYaa/CPgIdDNPlsUR14bxomkE
         X7rBIaZv7xD10OTLpod8pAbhAoemV10TWsg/SffcibFQWKZtTgKPJMl3v//Cl5djCUpX
         oAV4GfEh6CQmlRZj5o9GO9qp8Qyzj3wNkUAAxV/RfMFIpEcgXJZzBAvjs6GrbjuUDwDF
         NNU3TLBfBIfSzEn33Tlgz9t8zKKhOr/5e0vBZkjpspqWfO19I0stXL675EYNTurZzyTW
         rLyrd4GY1r7hG3ymi5At6NHzGVqZtKvFh3w/k4kqP4EwdHML671fAe4agepurIvROhNt
         s6OA==
X-Forwarded-Encrypted: i=1; AL+hErFQ8eCur0fMTaS/xQ5IVIIzKB5nxrIzNXBDy23sACnp8UgabGUWTzIED7akTxxCtiYFSQIJWUfikNsTetY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFh9ShlC/395jtIGw03OEZGWYEad98pAdRKe/5QNERirauQzlFi
	3s7l4i8UqlV4XuKALaj+w5xCyvCJjDrCXu8tVfLB2Ai2GEdb4R+NDIasEgJjhsFUwLHsqOeGmXE
	2rCfXoTdaA9TPum/lfG20v0Ei4P6j+qhkEw==
X-Received: from pfbgq36.prod.google.com ([2002:a05:6a00:3be4:b0:8e0:e5d2:f72a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:2e92:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f274c6544dmr24328865b3a.18.1798744739343;
 Thu, 31 Dec 2026 11:18:59 -0800 (PST)
Date: Thu, 31 Dec 2026 19:18:57 +0000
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
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231191856.396318-4-rathodpriyank@google.com>
Subject: [PATCH 0/2] PCI/AER: Serialize AER register updates with saved state
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, Dan Williams <djbw@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, Dave Jiang <dave.jiang@intel.com>, 
	Terry Bowman <terry.bowman@amd.com>, Robert Richter <rrichter@amd.com>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 2-patch series fixes races and lost updates between runtime AER
register writes and the saved AER capability state restored after reset
or suspend/resume.

Summary:
1. Add aer_info->lock (spinlock) to serialize pci_save_aer_state(),
   pci_restore_aer_state(), pci_store_saved_state(), and
   pci_load_saved_state() against concurrent AER register updates
   (including softirq pci_restore_state()).
2. Cache the saved AER state pointer in aer_info and convert
   pci_aer_unmask_internal_errors() to hold pci_cfg_access_lock() and
   aer_info->lock, skip disconnected or D3cold devices, and mirror
   modified bits into the saved state so reset/resume does not re-mask
   internal errors.

Testing:
- Reproduced the before-patch failure in QEMU q35 (lockdep enabled) on
  pci/next (82b2a2eebcde): pci_aer_unmask_internal_errors() lost the
  unmask across pci_restore_state().
- Verified after applying this series in QEMU q35 with lockdep enabled:
  unmasking persists across pci_restore_state() while preserving
  unrelated mask bits, D3cold/disconnected guards hold, and standalone
  boot completes with zero dmesg or lockdep splats.
- Verified per-commit W=1 C=2 KCFLAGS="-Werror" bisectability,
  kernel-doc -Werror, checkpatch.pl --strict, and Kconfig matrix
  (CONFIG_PCIEAER=n with dead-code elimination check, CONFIG_PM=n,
  CONFIG_PCI_IOV=n, CONFIG_PCI=n).

Based on pci/next (82b2a2eebcde).

Priyank Rathod (2):
  PCI/AER: Serialize AER register updates with saved state
  PCI/AER: Update saved state when unmasking internal errors

 drivers/pci/pci.c      |  13 +++-
 drivers/pci/pci.h      |   6 ++
 drivers/pci/pcie/aer.c | 145 +++++++++++++++++++++++++++++++++++++----
 3 files changed, 150 insertions(+), 14 deletions(-)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0.rc2.307.g244b56dba8-goog


