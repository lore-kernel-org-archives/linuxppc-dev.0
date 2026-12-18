Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45755606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6RWeLIc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCxb67nlz3bbY;
	Fri, 18 Dec 2026 14:36:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797564995;
	cv=none; b=gh+CQ4ojGwKvsvyzhnsYqw8VYGqnWNmqFt5mxxddImDPImiKOS/nSz8M8xleurIILMkZZ38St8FMrW8lK6oCwLLkeTXGtPVyz96pO8Bk7zxzstjqNIbIvWMRBl8li3S8DY5NucgjMHxmJfzhDsRjo33Kd4Yr7CzFw20ApVcn5ceCodt7ftq2W2wUGi4BpZGjC3+gANZNtK8nogUWlv7MDz7fc4UZ404L9X+FoIuTUV8jMn9YFRHOkaBMNBwoYf+i60+DH6QVrYtuw/KbznmVRaUnlVNkWtGcuGm5J+vdnj3nO4mj2Y923ktJddifgsONagDRBffhG1XpDqsl/cqgtw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797564995; c=relaxed/relaxed;
	bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=gnu3HdeC2251dW7w6l/mYJVFCTLK1HuYRojwXnqZuOF83mluEHcevCqKXL1IiJRxPq7/R1mbcEoZH2pxOqTbbprW3QSZVHSAMVjsCBg09s7+562IacjAAtS6FhA+/hw8gwtSfF/y3rHm0zLE/9NoRxOfSWC0nWnY+nZ9tJxDSPv5Q0+aCoCBeTRrPiSxfg2gOaLq2wI/dua0MxX+LN7QS5T7BzsYhRjxGY0guZsAf3XGRazYpTTTGHNwb9ANt6yRftIhVzfICnKPATcl91BIl9KQ5T/LMGpfKNV0fXWFoRTMRt6dmDXv9PlFlK8nkCTadPqfNHYubqkX4SNzoWd+qA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6RWeLIc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com; envelope-from=3p6okaw0kdiy1k3rynz1s8kxuqyyqvo.mywvsx47zzm-no5vs232.y9vkl2.y1q@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6RWeLIc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com; envelope-from=3p6okaw0kdiy1k3rynz1s8kxuqyyqvo.mywvsx47zzm-no5vs232.y9vkl2.y1q@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com [IPv6:2607:f8b0:4864:20::645])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCxZ1KTGz30DY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:36:33 +1100 (AEDT)
Received: by mail-pl1-x645.google.com with SMTP id d9443c01a7336-2f0651873abso15946405ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564992; x=1798169792; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
        b=X6RWeLIcTvpbP1ngdLZW+7IeERBYtLahbYdy4uuXJSKN839I0DxG+8n/zyhP94H9Pw
         Mn03/rKSx8VvewojqyvwiNB0SjKOSiEmP9+RfgFaA+2A1j7MLNCoxa6/Jsn0DSbzMNfF
         RQGXRLbBhuGAvmtpL1UQKVioHfAG5YbdCluGUVDNc5FjVx63/R5dCMIdbTDdQGs/6uSU
         ZpxyS2jf7M6PdpWVsUI8i2K5XcMlV/Ydz/jJZU/5LV/mH/VLQReuN1JwjqQ1uUFQDSC6
         UaFC3J10URkGkLmgrOli6uK1yxWxNcFHjZU/0m4hbTOh7NcN67Z5/+bKfCaiPxeX8BWW
         qLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564992; x=1798169792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
        b=UCYV8Cmxu1o2d7sWVb1wxqYuWZdZlWIYTqqXMOoQjxwzhXVWjFkDLGvBzuAuAaVAMi
         x9qeDgCKMnQfE75iUJrlrzhxEwSMBcgNkl0J9ZC4wgIG682aG/6r94YqICaT6Jz8Y6nd
         MkHcXQiTwhV3XMDMKu6UA0kvR7KftvVULUPnDcujlkK53Nc+r2jwUREO/vGBddc5tgCH
         acTcLSrVBUu+Z5ovwixOWiCYke+dMtQ7u2roddeOzGWAkOyoS21IUl92ZmGmLO1tlNIr
         fcS1tQijgiG151BpJHrNksDFJfxHVNKPDhY58UDXdvzoKvIPnRCCagm/w6t+pfGCaljG
         9NQQ==
X-Forwarded-Encrypted: i=1; AL+hErHmFSzvnUt31Q/IBikDsZxE+QJ2+6hPJ9D7dHAYT3s7T7caHImrYWhoOLjATYN9n7hP10H7B02y8gkm4sU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEZMzNZVAspv6DOSSiZXZ5L8i2REDTGsg8Ezim/8q1cf5hBqu/0
	EWpu6kwkpcf7ltODDtcQN+GzrMGlkgwNcMynC8XH9uw8U17NRXqdhH55Ck8QThXJSQWZpFFHIym
	Su8FIj6eFW/AEc6/CmFvs5o+NYJ0yUe7tVA==
X-Received: from plhs18.prod.google.com ([2002:a17:903:3212:b0:2ef:f76f:c4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d2cb:b0:2f0:7707:22a0 with SMTP id d9443c01a7336-2f56b5383e2mr8094885ad.16.1797564991546;
 Thu, 17 Dec 2026 19:36:31 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:27 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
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
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-3-rathodpriyank@google.com>
Subject: [PATCH 2/4] PCI: Return -ETIMEDOUT from pci_bus_error_reset() on
 failed reset
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pci_bus_error_reset() returns -ENOTTY both when no slot or bus reset is
available and when a reset was performed but the devices below the
bridge did not become accessible again, because
pci_bridge_wait_for_secondary_bus() and pci_dev_wait() report a timeout
as -ENOTTY.  Error recovery cannot tell "reset not attempted" from
"reset attempted and failed".

- Track whether pci_slot_reset() actually invoked the hotplug driver's
  ->reset_slot() callback and map a resulting -ENOTTY to -ETIMEDOUT.
- Map -ENOTTY from pci_bus_reset() after the Secondary Bus Reset was
  issued to -ETIMEDOUT.
- Document the return values of pci_bus_error_reset().

Probing and pci_dev_reset_slot_function() keep returning -ENOTTY, so
__pci_reset_function_locked() still falls through to the next reset
method.  All current callers of pci_bus_error_reset() treat any non-zero
return as failure, so there is no functional change for them.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 0960ae1a7e47..d789ecdf53b8 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -4988,21 +4988,30 @@ static int pci_parent_bus_reset(struct pci_dev *dev, bool probe)
 	return pci_bridge_secondary_bus_reset(dev->bus->self);
 }
 
-static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
+static int __pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe,
+				    bool *attempted)
 {
 	int rc = -ENOTTY;
 
 	if (!hotplug || !try_module_get(hotplug->owner))
 		return rc;
 
-	if (hotplug->ops->reset_slot)
+	if (hotplug->ops->reset_slot) {
+		if (attempted)
+			*attempted = !probe;
 		rc = hotplug->ops->reset_slot(hotplug, probe);
+	}
 
 	module_put(hotplug->owner);
 
 	return rc;
 }
 
+static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
+{
+	return __pci_reset_hotplug_slot(hotplug, probe, NULL);
+}
+
 static int pci_dev_reset_slot_function(struct pci_dev *dev, bool probe)
 {
 	if (dev->subordinate || !dev->slot ||
@@ -5665,6 +5674,7 @@ static void pci_slot_restore_locked(struct pci_slot *slot)
 
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
+	bool attempted = false;
 	int rc;
 
 	if (!slot || !pci_slot_resettable(slot))
@@ -5675,11 +5685,19 @@ static int pci_slot_reset(struct pci_slot *slot, bool probe)
 
 	might_sleep();
 
-	rc = pci_reset_hotplug_slot(slot->hotplug, probe);
+	rc = __pci_reset_hotplug_slot(slot->hotplug, probe, &attempted);
 
 	if (!probe)
 		pci_slot_unlock(slot);
 
+	/*
+	 * -ENOTTY after an attempted reset means the devices did not become
+	 * accessible again.  Report that as a timeout so callers can tell it
+	 * apart from a slot that does not support reset.
+	 */
+	if (attempted && rc == -ENOTTY)
+		rc = -ETIMEDOUT;
+
 	return rc;
 }
 
@@ -5748,7 +5766,8 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
 
 	pci_bus_unlock(bus);
 
-	return ret;
+	/* Devices did not become accessible after the reset, see above */
+	return ret == -ENOTTY ? -ETIMEDOUT : ret;
 }
 
 /**
@@ -5829,6 +5848,10 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 /**
  * pci_bus_error_reset - reset the bridge's subordinate bus
  * @bridge: The parent device that connects to the bus to reset
+ *
+ * Return: 0 on success, -ENOTTY if neither a slot nor a bus reset is
+ * available, or another negative error code (e.g. -ETIMEDOUT if devices
+ * did not become accessible again) if a reset was attempted but failed.
  */
 int pci_bus_error_reset(struct pci_dev *bridge)
 {

