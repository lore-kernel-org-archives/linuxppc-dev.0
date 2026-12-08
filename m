Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65ED4606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 15:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=COnTvMcK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkMn40yVGz2ySN;
	Wed, 09 Dec 2026 02:08:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796742536;
	cv=none; b=TCe23g3MzjztpwBq2QeehzT97StBFa8RFe9YMhscsEt+ESIv0oQOY/SROD6hl+S3i+KAbEt3Lw2Bh10yHstYVwIids2Sw5NEcK5WDvf+02/brdTEzzJ9qEA/lS1CfrtIObdTQDqp2BbeaFYHoYlXXvf2CLSJ1JKz7uR4RqWxQ8nxyLkzUfgWd4eScjJ1lRJWGcu3vJ1zgP429tM+aAWdLQsoe20gObxc4r5RwrBdIVeTWKJb4HOWHY4Ik8a0EygW7uPMRNTkz9VKGn5016MnD38E588+rzM+1qcThyx70X6S1I9mwCWIuya+xf06PeHM1koYMziwj1De/wgWLC3cZg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796742536; c=relaxed/relaxed;
	bh=Tb6V7BCIeqwMT8YvCuTl3ml6CUQS+EeDUBq7rD1gWh0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:content-type; b=WUXHLPquD0l5qjtDe3G0q5V7nPP2hlIUVLkN/bZjkgLG7o24oUXWgiEVZ8aJ/ll9XSrfbl0cFWJXM3NdntQKajHgPfKmkRWBtrpiJj5KP+pjBCTYgsrg2XCixabk52dffkXQOYyurNeqSZ8qTA/POMJY4jDVkcT0TbJOWoI05XpKTam9gauYEBCYIJj6u1dni5PTurE8ociu31tjLxfixRt8neref/2ZUM7wfmZWdkKAcXsanzO5nxWc2rWtG0yoFoUUUGoEC2ptLWLVW1otxMUay3fIn6GcdthpJ39Am21AbshCQowAXZApUjF2wu5wI2/cO9lU5+rhtn7wm5aK9A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=COnTvMcK; dkim-atps=neutral; spf=pass (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=thuth@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=COnTvMcK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=thuth@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkMn23sBlz2ySJ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 02:08:52 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796742534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Tb6V7BCIeqwMT8YvCuTl3ml6CUQS+EeDUBq7rD1gWh0=;
	b=COnTvMcK3bMETdk+NRJ9thzgmwYYsdBK1nxwloPvNlUpcmd44MEbSBpSZqU7GdpaYD8I/d
	ne2d/+TIOoTC74dox4rrsR1bv+/6YmVr+zu14OtBiS9eSP0xssE8tlMAPo+S7idR74S2Ka
	M8UXGj4UpuILmtEpTJFFefrgkWllJnQ=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-77-pEe33Y8EPfym-3-vY5y6Mw-1; Tue,
 8 Dec 2026 15:08:45 +0000
X-MC-Unique: pEe33Y8EPfym-3-vY5y6Mw-1
X-Mimecast-MFC-AGG-ID: pEe33Y8EPfym-3-vY5y6Mw_1796742524
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8171D1977514;
	Tue,  8 Dec 2026 15:08:43 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8121E67A;
	Tue,  8 Dec 2026 15:08:41 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: kvm@vger.kernel.org,
	Amit Machhiwal <amachhiw@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org,
	Laurent Vivier <lvivier@redhat.com>,
	Chinmay Rath  <rathc@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>
Subject: [kvm-unit-tests PATCH] powerpc: Avoid dynamic relocations in the read-only text segment
Date: Tue,  8 Dec 2026 16:08:40 +0100
Message-ID: <20261208150840.827278-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: yYGf0VWAYlQrTdYZ7-fsTtqAFyAZ2p8rxlMZ7Lhyjj4_1796742524
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cstart64.S stores the absolute addresses of stackptr, tocptr and
dynamic_start in the .init section, and of tocptr in the .text section.
Since the tests are linked with -pie, each of these words needs an
R_PPC64_RELATIVE dynamic relocation in the read-only text segment.
Newer versions of GNU ld complain about this:

  ld.bfd: powerpc/cstart64.o: warning: relocation against `stackptr'
  in read-only section `.init'

or even fail with "read-only segment has dynamic relocations". So far
this has been hidden by linking with "-z notext" (see commit a2891d95
"powerpc: Link with -z notext").

Most of the code that loads p_stack, p_toc and p_dyn already adds the
runtime address of "start" to the loaded values, so it treats them as
offsets from "start" anyway (since the code runs before the "relocate"
function is called). Store them as offsets from the local "start" label
instead. The linker resolves these PC-relative values statically
(R_PPC64_REL64), so no dynamic relocation is needed now.

The users of p_toc in start_secondary and of p_toc_text in call_handler
used to rely on the values being patched by relocate(), so they now have
to add the runtime base address in r31 explicitly, too.

With this change the powerpc binaries can be linked with -pie without
"-z notext".

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 This patch is required a prerequisite for:
 https://lore.kernel.org/kvm/20261113120101.145183-1-thuth@redhat.com/

 powerpc/cstart64.S | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/powerpc/cstart64.S b/powerpc/cstart64.S
index 86dfc7fc..70f6d623 100644
--- a/powerpc/cstart64.S
+++ b/powerpc/cstart64.S
@@ -142,6 +142,7 @@ start_secondary:
 	subi	r31, r31, 0b - start	/* QEMU's kernel load address */
 
 	ld	r2, (p_toc - start)(r31)
+	add	r2, r2, r31
 
 	LOAD_REG_ADDR(r9, cpus)
 	li	r8,0
@@ -169,14 +170,14 @@ start_secondary:
 	b	halt
 
 .align 3
-p_stack:	.llong  stackptr
-p_toc:		.llong  tocptr
-p_dyn:		.llong  dynamic_start
+p_stack:	.llong  stackptr - start
+p_toc:		.llong  tocptr - start
+p_dyn:		.llong  dynamic_start - start
 
 .text
 start_text:
 .align 3
-p_toc_text:	.llong	tocptr
+p_toc_text:	.llong	tocptr - start_text
 
 .align 3
 .globl hcall
@@ -253,6 +254,7 @@ call_handler:
 0:	mflr	r31
 	subi	r31, r31, 0b - start_text
 	ld	r2, (p_toc_text - start_text)(r31)
+	add	r2, r2, r31
 
 	/* call generic handler */
 
-- 
2.56.1


