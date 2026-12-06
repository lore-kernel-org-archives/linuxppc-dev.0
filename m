Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5B6606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 16:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com.au header.i=@yahoo.com.au header.a=rsa-sha256 header.s=s2048 header.b=tBN1wgAY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jj9qv5Wkvz2xGr;
	Mon, 07 Dec 2026 03:37:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=34.2.94.17
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796575035;
	cv=none; b=jocT1ovocmUZraZjJxp9zJUr2B3v4HgHXhTLlvJYpamk1NWfphWfsKqBrGA+rRYxEocTY+FeKjgYE2NyQbdeBIamq875zXApPvzsXUaSd0ws6bsEpBu46L+iuFxWdYRZO3YB+jC20FYLxLUrDPzTi03/gAPFNi3vlKDyZlOTZDdn1UTOzn6ifxRMsL5XO0gn/Dh5WfM+nSxG3w/j0VC7dmTdUPq+hHcYfA9Z/4pPE/yIUA+FOKyIxf1VrSD/yWsmJaijRxpsCNqGaR+nLfP98vlfpc8KT4yY8W/i7shA2VO/k8Aa7SWJ+SNT8kldeDnssShwX8JVS2bsuEEam4nc1g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796575035; c=relaxed/relaxed;
	bh=WFv+6F6GIoc7E4zaKATGdB1EC33Sh7BF5PLjZEgSrNw=;
	h=Content-Type:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To; b=LI/uv1ZvelCKTfadml9DSQZziDUxZov2T+QV3oCIvVYHQm6AxzlP5v6PRJGjO00ZVK6J7NAuMp6tabxitcalWSccVDfURXHnYhcleUnNbZax6StQK1UFcLNYNEIetMybJZ9V9XEkFEGLzNzspJoa04+zsZfL3CECjtkq85DZxDIsXSFqgwi077goxrq9HNu3C3yOJhgX1VJY6w25BnxP1iMOxmiylSekcH+mdCnO5TQHGDlIu5Oo4OyaJdawOdgrUre0fmdWLN1ZkI7JNDtlzF7NBfZCbfxC/XMW00WdB2luS+jOgKMJgz/VkReH9BqmkDX1OpKES4jfncnORWIBCg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com.au; dkim=pass (2048-bit key; unprotected) header.d=yahoo.com.au header.i=@yahoo.com.au header.a=rsa-sha256 header.s=s2048 header.b=tBN1wgAY; dkim-atps=neutral; spf=pass (client-ip=34.2.94.17; helo=sonic.asd.mail.yahoo.com; envelope-from=hypexed@yahoo.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=yahoo.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=yahoo.com.au header.i=@yahoo.com.au header.a=rsa-sha256 header.s=s2048 header.b=tBN1wgAY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=yahoo.com.au (client-ip=34.2.94.17; helo=sonic.asd.mail.yahoo.com; envelope-from=hypexed@yahoo.com.au; receiver=lists.ozlabs.org)
Received: from sonic.asd.mail.yahoo.com (sonic-asse2-0018.asd.mail.yahoo.com [34.2.94.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jj9qv0y3rz2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:37:15 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com.au; s=s2048; t=1796575032; bh=WFv+6F6GIoc7E4zaKATGdB1EC33Sh7BF5PLjZEgSrNw=; h=Content-Type:Date:Subject:To:Cc:References:From:In-Reply-To:From:Subject:Reply-To:Content-Type; b=tBN1wgAYWg7W/PdUyBRp0Uqkh5naSlHdToEUYffhguNgigR1vtfbzr8VvQqx9hnu0KWNMJPssI3Bql3PmdxhUvX6X4SxLfLP2OusEp9+JsRW2Ma944I8upuBPLRkFs86s6gcC5K9pafJwZ3cyjT/Efid0hs2SjkgwsRIu9G1NelTx35W0MUHImk0rsYPcW0MLVI4O9Cf6TS+0D5ooGF0cwJRrfniOJ8amLiNjloeSLCdKBw7YiFoeelPlLveSuXp6ywH1q0nff6yfzCj2vmlnTNCRGwmC+8UUcCLimTo7fUkAim2xvshvtPiznRwwTaWK0Pwa5dOwK2c7bjgLgLl8Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796575032; bh=c0XvwH0lmBcV6AxZW8sGKHgARE9SScPm5mwE7YZETOU=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=K8MD5v1om4gMHV6frq3D4O0pmd3TG6X/mZIhzlq4yRz65fSqHcrvW1iwMKKpi03a8Ii9v2cj9weyRtII2P7ALhBRwcnDHONPS/4FJ/khVWcIcG0bNZfngKQ7cJVhruFVqJAQTU6BbhYvv0fO79RvPdNC+GzqGrotw479tY4+ShWB/w4vHVHP9z/xTFgcQiYKh1fQWy6wveJOcv5xAP1Zi4CQtfrhD6D5Db9E5bmPqvd1f8ggpbznHb6G5K3mNiXpXH2pJsDEq3MtKGig9iNU0aOtvvpGu0Lv2aaxUvYXfCh6vY2vRN0ZFwVTA8sZ1FOpGbrWgIXvYKj+V0KVleCQFw==
X-YMail-OSG: 0A0Mj4EVM1miJRTd2PWkP0aQcODNtHTDdhb2p4skI2YjTT5HIdr9ad6f_NynaFP
 76fFpZNsZmHv85PljNIPE.x2zjbxDXfowyG1_iGfY1oIX46O_2xgm5SMjbqo3qamIZPjic2.Mw6I
 aToE2g66TxJCKG4P5rb36jFIrMTNJzfE7hNp8Djrt5moxJY1zJtdyjgi7dIqtwlMjq.e1.4dJ_90
 8.UFDCuxAOflEIfA6qimqzn1K.fqi7YRZU3JcWKED9.jdUV8RsGYIr2Afqg.E9vgHKiUKV2qoW0z
 bZGcBfNNnjGcs6CTsgBS6pCUp8WXJHzcmrMIROu8YtwYZtNQH0pNPIq0BGpMvf_nDWGx0rMbbcu_
 AMQkZVGIRARXdTRrKQUquKUKH7lr.67Y7.2gZBcZ0MR5NAXDXbo27WAOcHxxdDCrpV3fw4ejguQj
 zURgZadSqc0JB7dmLVQe0OHwp_FTo_VMiDggAk8wqIlsKwEBptNBJMbH5lBwlbxCUQD4LSTh8w5A
 ETo4K1MtggeqPfXkCXZLuDUGJn3mPndFPfNc8Tw3ic078uLU5aegMA2d.Kdw5knoSaHjAfREl8eo
 2piLZF68pz57BfqRIAUyoOlvwQ.KkjaWgiMb1Mtxo1St0FzLiTrquahISO65lFeNLkE2hPfBRmWp
 yaud.hgRFpTO9mqj8IO43cra1X5RPCTPtND48kS.XqB8VLQ1ez1WQAmupVHiEVdDs57JDDS8DGSu
 s1173m6FEvy8UYgCQ5vHgEAkjd2PNUe0gYgp7YdFipRJRFqctop6TV2C_eWKDAmqm9YhXrsez65h
 bbrIBtIVFLTtk06pfIEgiIFNSV7Mbk_ESoaTbo0nuIUvgFWgJmPeReboAiY6RR9ubbbUMjvJbp4d
 rBvGTrdPDgqYTRLVwC_GP0ptKNy9K2jVguS1TsMaXD_TybBDKpW.f8MOqA.Rj47q99KPA1U2Nl93
 XR4.Lmt2GCsTfNXelULxaZQ1IBoGEmprKY8Stshi5S04.IEgIQ5AUuP9e.d.fufBDX37v5c4CDAb
 gEu1IZCYnhGyQKszw4DRYPjQu4zlPiKAJivvSxEgV54p.zN_o_EECev3Shya6dsptY6cTn4_SjDl
 KD40RgOWaOlVQLEGJubxmtY0EYkU5g_G2Ko4vnNxc45p9yB3h.OwRCL9CfPJXoOvXctwtR0QiXmD
 9mFYngqclPEVUmMRiMVg0_eXzGqnbZOnoagtl5daQkI2y37hKki1OMHrSou4yU9QUdV8hhNBo9tm
 uqdGFrrJdQyAwpbBoQoko6D1A2x2YZLrejc24X1_Xj5wxK4OgORaIh5F8B6NaJt2Ant7XBCmf4l5
 S8x38mug8qpAunldJccZVowp_ug0gVNfBCqPIlohFgrCtz.tBarXjmYubaD8vRifuJLoxn.WuK.r
 OqDfhWLerTGODOhnIlH3xcVW0rmfca1d8Azsu2uHRsUdVgXaIYsmF5HOz247fh4RA3dKlEawFZeC
 fzkXz5MNc8ANJJOdOqHre4SZ8MCt64Myb8UN3115B1xq1IacQ8kkSsZ1uwBQKBGE_Wcd9s6poYkQ
 r3GnfrY9D30dW4SVR0l6NEA25cnJ9anwoGj3Oipv7VPPuX6p28AUfShNTFfVcjmMIQ1cgrVH_PJJ
 Pg0iA538XGFYPm2cNAOb_rNc9s21tyjLVj5Mt9CqdJQCJGbqvwSNClE47OKEZ2dMsVko6MwvOWgK
 aaWYrnU1Ta.J6csUTwC6HWCJGiXPemKYgjstaXxAVMSjFdpq2gP7_H5qZHkj0oYM7q1ZNAhmVhhf
 AYnCtI12Y2AFGzvC9UE7xpOsVhjcd4BywK_K7gwqjECAFpnW5H0hePxz1_wypbpixYK7hAbfU7AS
 EoEWXRJhjEl0o_doRLl7Q2DQ.Oc.uIXOiQxUaNYwRZ7IBpthoVUGpghBLnx8jLyJX7WRVBh4buyX
 6wGUMz241jMvyh4W2_raaq_9PpSaFtrn7MJyvdJw8dO9hNtnXU_EdA.wohft1QpV0SOXaJ0reKK5
 Euw7l0bupeNVi9lTTC.gqdlIpAzlaDhduLB5YUbZIfMLcVLWb1eq9nrqGZhimu_pdz_M-
X-Sonic-MF: <hypexed@yahoo.com.au>
X-Sonic-ID: cb362d10-1490-4ff4-a90d-0384929e815d
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-asse2-prod-sonicconsumer-svc-105 with HTTP; Sun, 6 Dec 2026 16:37:12 +0000
Received: from dip40.lsn.gq1.yahoo.com ([67.195.161.49])
          by hello (SMTP) with SMTP ID 462ca400e3448b6522a5c422df4ee90a;
          Sun, 06 Dec 2026 16:37:10 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="------------t780hsloctO6GyXcXo8QoM91"
Message-ID: <b12c47b7-cd71-42da-93ee-8ef7cfca632c@yahoo.com.au>
Date: Mon, 7 Dec 2026 03:37:03 +1100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PREEMPT] Kernel panic - not syncing: stack-protector: Kernel
 stack is corrupted
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Christian Zigotzky <chzigotzky@xenosoft.de>,
 Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
 Narayana Murty N <nnmlinux@linux.ibm.com>, maddy@linux.ibm.com,
 linuxppc-dev@lists.ozlabs.org, mpe@ellerman.id.au, npiggin@gmail.com,
 linux-kernel@vger.kernel.org, msuchanek@suse.de, harshpb@linux.ibm.com,
 gautam@linux.ibm.com, amachhiw@linux.ibm.com, venkat88@linux.ibm.com,
 "R.T.Dickinson" <rtd2@xtra.co.nz>, mad skateman <madskateman@gmail.com>,
 Christian Zigotzky <info@xenosoft.de>
References: <c485c31c-1330-4be2-bb95-447cefa82c1e@linux.ibm.com>
 <4FED0F6E-890F-4482-99F3-39D7520C48FE@xenosoft.de>
 <00f8e9aa-c3ec-1911-d81f-291d3c6ae8f0@xenosoft.de>
 <fb22e9be-3d8d-4849-b191-d004f9b6c457@linux.ibm.com>
 <c7636032-b541-4ae9-b3b6-e3bf6fcec143@xenosoft.de>
 <2abc8e2a-66ad-42ba-8dd5-cf82138b620e@yahoo.com.au>
 <9097026f-4429-4294-955c-abc6ede5277d@kernel.org>
Content-Language: en-US
From: Damien Stewart <hypexed@yahoo.com.au>
In-Reply-To: <9097026f-4429-4294-955c-abc6ede5277d@kernel.org>
X-Mailer: WebService/1.1.27159 mail.core.serving.mcws.prd.acl:role.token.mcws.jsmtp.yahoo
X-Spam-Status: No, score=-1.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------t780hsloctO6GyXcXo8QoM91
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi.

On 6/12/26 9:53 pm, Christophe Leroy (CS GROUP) wrote:
>
> Can you provide more details, like the disassembly of the function 
> where you suspect the use of r10 being a problem ?


Yes, I have isolated the suspected code block here that sits on the end 
of the srcu_gp_start_if_needed() function, with what looks like 
__srcu_read_unlock_nmisafe() inlined. I've commented on the relevant 
instructions. There is r13 moved to r10, an atomic operation, then 
access from r10.

|c00000000014a508 <srcu_gp_start_if_needed>: c00000000014a508: 3c 4c 02 
0e addis r2,r12,526 c00000000014a50c: 38 42 95 f8 addi r2,r2,-27144 ... 
c00000000014a6c8: 7d aa 6b 78 mr r10,r13 ; PACA cache c00000000014a6cc: 
7d 29 da 14 add r9,r9,r27 c00000000014a6d0: 7d 29 42 14 add r9,r9,r8 
c00000000014a6d4: 39 09 00 08 addi r8,r9,8 c00000000014a6d8: 7c e0 40 a8 
ldarx r7,0,r8 c00000000014a6dc: 30 e7 00 01 addic r7,r7,1 
c00000000014a6e0: 7c e0 41 ad stdcx. r7,0,r8 c00000000014a6e4: 40 c2 ff 
f4 bne- c00000000014a6d8 <srcu_gp_start_if_needed+0x1d0> 
c00000000014a6e8: e9 21 00 48 ld r9,72(r1) c00000000014a6ec: e9 4a 08 70 
ld r10,2160(r10) ; PACA crash! c00000000014a6f0: 7d 29 52 79 xor. 
r9,r9,r10 ; Corrupted canary c00000000014a6f4: 39 40 00 00 li r10,0 
c00000000014a6f8: 40 82 03 18 bne c00000000014aa10 
<srcu_gp_start_if_needed+0x508> ... c00000000014aa10: fa e1 00 58 std 
r23,88(r1) c00000000014aa14: 49 77 50 11 bl c0000000018bfa24 
<__stack_chk_fail+0x8> c00000000014aa18: 60 00 00 00 nop 
c00000000014aa1c <call_srcu>:|


I had kernel panic at srcu_gp_start_if_needed+0x510/0x514 which should 
correspond to C00000000014AA18 after __stack_chk_fail call.

>
> What do you mean by "Which option CONFIG_STACKPROTECTOR should enable" ?
> STACKPROTECTOR cannot be selected if the compiler doesn't support 
> -mstackprotector-guard-reg=r13,  see commit bf6cbd0c87f3 ("powerpc: 
> Fix stackprotector detection for non-glibc toolchains") and commit 
> 06ec27aea9fc ("powerpc/64: add stack protector support")


Sorry I put that backwards. I meant the CONFIG_STACKPROTECTOR option 
should enable "-mstack-protector-guard-reg=r13" being passed as switch 
to compiler. Of course it needs to be supported in compiler.

>
> So with older compilers you just can't select CONFIG_STACKPROTECTOR 
> because powerpc doesn't select CONFIG_HAVE_STACKPROTECTOR in that case.
>
> Christophe 


And in that case the compiler needs to be made aware that r13 is 
volatile in the case it has cached it, somehow. Like in ASM above.


-- 
My regards,

Damien Stewart.

--------------t780hsloctO6GyXcXo8QoM91
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <div class="moz-cite-prefix"><font face="monospace">Hi.</font></div>
    <div class="moz-cite-prefix"><font face="monospace"><br>
      </font> </div>
    <div class="moz-cite-prefix"><font face="monospace">On 6/12/26 9:53
        pm, Christophe Leroy (CS GROUP) wrote:<br>
      </font> </div>
    <blockquote type="cite"
      cite="mid:9097026f-4429-4294-955c-abc6ede5277d@kernel.org"><font
        face="monospace"><br>
        Can you provide more details, like the disassembly of the
        function where you suspect the use of r10 being a problem ? <br>
      </font> </blockquote>
    <p><font face="monospace"><br>
      </font> </p>
    <p><font face="monospace">Yes, I have isolated the suspected code
        block here that sits on the end of the srcu_gp_start_if_needed()
        function, with what looks like __srcu_read_unlock_nmisafe()
        inlined. I've commented on the relevant instructions. There is
        r13 moved to r10, an atomic operation, then access from r10.</font></p>
    <pre class="notranslate"><code class="notranslate">c00000000014a508 &lt;srcu_gp_start_if_needed&gt;:
c00000000014a508:	3c 4c 02 0e 	addis   r2,r12,526
c00000000014a50c:	38 42 95 f8 	addi    r2,r2,-27144
...
c00000000014a6c8:	7d aa 6b 78 	mr      r10,r13            ; PACA cache
c00000000014a6cc:	7d 29 da 14 	add     r9,r9,r27
c00000000014a6d0:	7d 29 42 14 	add     r9,r9,r8
c00000000014a6d4:	39 09 00 08 	addi    r8,r9,8
c00000000014a6d8:	7c e0 40 a8 	ldarx   r7,0,r8
c00000000014a6dc:	30 e7 00 01 	addic   r7,r7,1
c00000000014a6e0:	7c e0 41 ad 	stdcx.  r7,0,r8
c00000000014a6e4:	40 c2 ff f4 	bne-    c00000000014a6d8 &lt;srcu_gp_start_if_needed+0x1d0&gt;
c00000000014a6e8:	e9 21 00 48 	ld      r9,72(r1)
c00000000014a6ec:	e9 4a 08 70 	ld      r10,2160(r10)     ; PACA crash!
c00000000014a6f0:	7d 29 52 79 	xor.    r9,r9,r10         ; Corrupted canary
c00000000014a6f4:	39 40 00 00 	li      r10,0
c00000000014a6f8:	40 82 03 18 	bne     c00000000014aa10 &lt;srcu_gp_start_if_needed+0x508&gt;
...
c00000000014aa10:	fa e1 00 58 	std     r23,88(r1)
c00000000014aa14:	49 77 50 11 	bl      c0000000018bfa24 &lt;__stack_chk_fail+0x8&gt;
c00000000014aa18:	60 00 00 00 	nop

c00000000014aa1c &lt;call_srcu&gt;:</code></pre>
    <p><font face="monospace"><br>
        I had kernel panic at srcu_gp_start_if_needed+0x510/0x514 which
        should correspond to C00000000014AA18 after __stack_chk_fail
        call.</font></p>
    <blockquote type="cite"
      cite="mid:9097026f-4429-4294-955c-abc6ede5277d@kernel.org"><font
        face="monospace"><br>
        What do you mean by "Which option CONFIG_STACKPROTECTOR should
        enable" ? <br>
        STACKPROTECTOR cannot be selected if the compiler doesn't
        support -mstackprotector-guard-reg=r13,  see commit bf6cbd0c87f3
        ("powerpc: Fix stackprotector detection for non-glibc
        toolchains") and commit 06ec27aea9fc ("powerpc/64: add stack
        protector support") <br>
      </font> </blockquote>
    <p><font face="monospace"><br>
      </font> </p>
    <p><font face="monospace">Sorry I put that backwards. I meant
        the CONFIG_STACKPROTECTOR option should
        enable "-mstack-protector-guard-reg=r13" being passed as switch
        to compiler. Of course it needs to be supported in compiler.</font></p>
    <blockquote type="cite"
      cite="mid:9097026f-4429-4294-955c-abc6ede5277d@kernel.org"><font
        face="monospace"><br>
        So with older compilers you just can't select
        CONFIG_STACKPROTECTOR because powerpc doesn't select
        CONFIG_HAVE_STACKPROTECTOR in that case. <br>
      </font> <font face="monospace"><br>
        Christophe </font></blockquote>
    <p><font face="monospace"><br>
      </font> </p>
    <p><font face="monospace">And in that case the compiler needs to be
        made aware that r13 is volatile in the case it has cached it,
        somehow. Like in ASM above.</font></p>
    <p><font face="monospace"><br>
      </font> </p>
    <pre class="moz-signature" cols="72">-- 
My regards,

Damien Stewart.</pre>
  </body>
</html>

--------------t780hsloctO6GyXcXo8QoM91--

