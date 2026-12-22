Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B12606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7eUm602
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqX3FVxz3bgq;
	Tue, 22 Dec 2026 21:25:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935128;
	cv=none; b=fYDFfyPtetzvfxbEJj5CbMnRcF2vcL6G9UgxhNJnyNRwRhw54OLrrxVPQIaIctGwzm1gyQ87R85GvS8smEDtR9x+WvuXCJiN+N/S8BfZCYFjJitKlEM7H3d35rn6raKrjapE2sve0cxTsz+T8bNFE3cR4qs3Cmygi3vro81fzFtm1cILOehaaxwSE8MJwYHRDEOZsflRy+lj7cG5JXUv6Ebbw11HH7WVMRezjz0r3Hwv44y0wAZTscgOAgAwvYuxMC2Zk9trxzmlTW9vDJdYSNrjjeqneYWUBKavg86a/IfUYiSMlCF4AnPhYL8uKcloqkp7IiuabU07jrpxW43y8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935128; c=relaxed/relaxed;
	bh=ptKSXaXUQNJYT1ToE0W5I3j+hGYy31ekveI8MRI7LEM=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=jDG/FsT0gN5Oo3DWReU6Y+96Ik+uCgoEWAKqoIgPtN0ApuLW22JpRiyvW33V33HX1ikgDKPRXFZv7CpZMI1zfTz3kBI79LPX1As9d1DAwgbwiLGP0SNr1vza9TNBliHSaddn0/ftme3xSDddZEpfNc625lST+1oCNDXRHdGHjbW9HQJX+3o3SfVoZTEByvcCXcRYOn53XVsfN83fbaoFn8wjWFqQKEDFMehTkVm57OWG8sILBnXBMG9FbtyYa3Z11LavFWBWRW4v+SMmD30KIoju4hHzqn499vsFJ2OZ2rOMzWKRdhCRc48fWGLuSsIKVgqv63/vQnolrsT945fSzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7eUm602; dkim-atps=neutral; spf=pass (client-ip=209.85.210.174; helo=mail-pf1-f174.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7eUm602;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.210.174; helo=mail-pf1-f174.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrqW5XpBz3bV5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:27 +1100 (AEDT)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so227892b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935125; x=1798539925; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptKSXaXUQNJYT1ToE0W5I3j+hGYy31ekveI8MRI7LEM=;
        b=a7eUm602J0F3eTZ+/loMydrtsCX2HMlA0ea+5bCEqjo2r43vDUIus3ncaaTIPdeTn6
         oWb5bBEAiMGHYmEm75b6xv/juGLY5jnZrgOu7+gWMLewMYOK2pKABqHAD3Nu2WMzulHF
         KHLt7k9FRJDsbAtPECRSQGKBi6HqPsjFEGG8NvqRH9kbsK0cj0hx/Gcz/iqM/ESNjsE4
         cEsinEtPX8SWEybRxRchYdqfOzxLttlUAAjHIsZzCo6A+Gx9RtCF7rfPJCzIg1gbjsdS
         Tk5vuMhPTjUoXAFjNaVsqP64NLo7zCTQHC4UScObUJLJMXdPF5ataabEeULxDMlDIoH6
         hWWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935125; x=1798539925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ptKSXaXUQNJYT1ToE0W5I3j+hGYy31ekveI8MRI7LEM=;
        b=CSMtQ5X33P+xIvFyCTUBFEzSC4GcRdXfTPJwVOrTCiQMKfDVTaTAj7JMdjUTsZO9QL
         y1JKE/r9AEBGgEZ3aF5v803dPzhtPQG2LFf57nnZvHVRJ3i3j+dLGM1RcU2fOb8GPm5/
         wCYQgaVXDtTNUg/Ri9szUCXMsgvmp7pcQGExTWjkvULMB0tw/gQfUn3vdq0oBubCHy75
         qolZkhLzDzIg9QMBsyPD9HVhJJ5VoRtos8akKBFAfOl2qQY60x0Y/yamCy8mLm6BWnuJ
         vcDBQ0gzcvENdYeHVJ5U3LTvttYiCTkrBoH+9+UYOOAS3U7zLYC/8w157Or0nf58gSbI
         7gKA==
X-Gm-Message-State: AB4q+uEnYWEzUuudWDJZpKzVs2xwE/FK5WiLEqxIWFWXVr84TcH13lOh
	B/W5sgNb7Ec9v8hrOu0adt+tqJNrBomkTQRAUmIDK02KsdiXLScvGuDd0/rlyA==
X-Gm-Gg: AZFdTZdk++OEMmz7/HXa22eVIb/GqcomfMIjzSy1jJoPGMib9sfQXPOE2+m3mkRuqFp
	SD3+njDV0v7x2Vu7M9Vp5Frgs0uJHrUIvgclUYS+B16uf5Xfl1YAM7wQzTq1KPMT2v0CzdhfJfD
	0jRbbrasHPVElZIsDOUuYdYGexAaUbIZdbL+7Ot+gY72rZfM9FF0cybvOtpViWDbezlB4kv50r7
	CRpJ0rOV67CHVza+e6OuDezl/uu6ovjTlswEbEmuibe0myXPP65BpAQiCY8z0qGURAZGC6+SLQ1
	0VVtZGACX590YkNulpxkAWx5CulL81EwUH0lmCfC3jysBh3bYtFEVu1XVrTNSr/E2OA/icZrIvd
	Qk0bC0MwR8o5ZfeLVP2NtS/HJ5AREz1Myx0TGPP2315Vs1ZgDVP51OonhtPuwhHll0mtl4IVok2
	YUyr7INPjxyiRdPB/0nNGV4D2y9a+5osBsSVupxlReUnouxsyxA2MQ+rrVgyFVmAl6tzTZRgonT
	KL9gg0VJfztjZlbzv6fb974i4TD+I2OmV3VZwYSW+g2KOueUXBP1Tq3efIJtWzRhcXlhZcCkriC
	UFedqK1a3u//NqnLhRjSrZVMiiic1XOkadgBEISpNoy7QdxhetGIMB8=
X-Received: by 2002:a17:90b:51c2:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3bbbb45617emr1389329a91.34.1797935125277;
        Tue, 22 Dec 2026 02:25:25 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:24 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 12/15] pseries/papr_scm: Don't look at struct page in the MCE handler
Date: Tue, 22 Dec 2026 15:53:59 +0530
Message-Id: <ecc7bcd6f14384477cffcb64a5378c864662ba26.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A memory error (UE) in a pmem namespace which has no struct pages
e.g. a raw mode namespace, can crash the kernel in the MCE handler of
papr_scm for e.g. like this:

  BUG: Unable to handle kernel data access on read at 0xc00c0000004000c0
  Faulting instruction address: 0xc0000000001bb428
  Oops: Kernel access of bad area, sig: 11 [#1]
  Workqueue: events machine_process_ue_event
  NIP [c0000000001bb428] handle_mce_ue+0x84/0x144
  Call Trace:
    notifier_call_chain+0x114/0x284
    blocking_notifier_call_chain+0x64/0xac
    machine_process_ue_event+0x98/0x100
    process_one_work+0x3cc/0x8bc
    worker_thread+0x300/0x498
    kthread+0x174/0x1ac

This is because handle_mce_ue() looks up the struct page of the
reported address, which may not exist. Here:

	!is_zone_device_page(pfn_to_page(phys_addr >> PAGE_SHIFT))

Persistent memory only has struct pages if its namespace was set up
with a memmap. Without one this reads a struct page which does not
exist. That can fault as shown above or it can read garbage and
return without recording the bad block.

handle_mce_ue() only has to first check whether the address belongs to
one of the nvdimm regions. This function walks over the regions which
already checks for that, by comparing the address with the resource of
each region.

So, fix this by dropping the struct page check - which is unncessary and
wrong.

Fixes: 85343a8da2d9 ("powerpc/papr/scm: Add bad memory ranges to nvdimm bad ranges")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index d008dba56708..2a04bf59b853 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -1338,8 +1338,7 @@ static int handle_mce_ue(struct notifier_block *nb, unsigned long val,
 	phys_addr = evt->u.ue_error.physical_address +
 			(evt->u.ue_error.effective_address & ~PAGE_MASK);

-	if (!evt->u.ue_error.physical_address_provided ||
-	    !is_zone_device_page(pfn_to_page(phys_addr >> PAGE_SHIFT)))
+	if (!evt->u.ue_error.physical_address_provided)
 		return NOTIFY_DONE;

 	/* mce notifier is called from a process context, so mutex is safe */
--
2.39.5


