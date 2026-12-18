Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB7D606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 19:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omZc2d4d
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrdfk3fjkz3bsR;
	Sat, 19 Dec 2026 06:55:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::633" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797615427;
	cv=pass; b=M+7TYTmh4EPQk2cygoKHQloPK4m5hQrKPvsYJSixMEimUPb7XCdh1/KN+VZLmuLCNCor+EsjymOO9u3X+Rz7wJc7lWSQoodlxZv+CzHHUC+xM/5HCJGqtq0TsbHkmzoTQNC4mnq+gJ5HcNFrGnWR/X6KWeiPhxCroKawrfgPeQ+Ye9BHmfQ8W12I9XENIhH+YOgKDy7kZLayHFXgFgLvWx5K/i+bubpThxynYfAnIA7LiLr9QCD73GPhf/IitDBG5/pjSE1clJqQmSgoqe4rajbgyVpgbO1P0JarQqVmXN9fDndcJdIz3oZzmNy3sEMpgB35tJSvh3YXvlQmScgSEQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797615427; c=relaxed/relaxed;
	bh=xFwkJDiOSAz1gVENAhTr1ZFgD7zV9X6Kkab3LIjZ+1A=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=aFGq9nEqfe3XFClLiyF7xWa3NPfC50fv/MElPWwMCI1NWbP4DFHBTJErJdO3wPaax3B34bjlYnaDL2kS0ypQpJfvEOob6885RJtnZ8seu3wXzz/lrQVc1K+MKKtpMvZNGyY6wvsOo93QbJgzC6cDyKTjM0W76Z/as+3zUqFuT71zM8NnxRY0shcfqCXYlhX4AdJm4dUdiDcIfjK/GbEJFmlVDEoBarAFQDCr1qLSdielaGdEa5bUtFXCNk7XHwfXue4JHrrzBEoa1w7w/a4ksO8JXACjosaaiOAjRN450YO7y4NmFo7W72gf34d995sSzffwBQSQkWZjV/fa48VmkQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omZc2d4d; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com; envelope-from=sergiydjan@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omZc2d4d;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com; envelope-from=sergiydjan@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com [IPv6:2a00:1450:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrZbQ5CjDz3bX3
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 04:37:06 +1100 (AEDT)
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c4d28f75d62so331249466b.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 09:37:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615423; cv=none;
        d=google.com; s=arc-20260327;
        b=aLOCr3rvxMlCmpN2CiXT1Zyhu0ptwItzgxOmg6AV7LP7U1X4/3iicSnIDoGb0xQTMy
         b43+StPQFzu9o/sp0hbb9BkBomQ2Coev5Sug/A9FpVFQjtwC4MUemg4aQ071WLkdcQw1
         5YQpaVie7Bm44hi4eC10/MAAuVsrIPOQk53NIR/s+NAr3tjpsyuXlHeHvILgRQ6KHqoC
         6Mscm4kD8yauGV1N1XV4mPWuE9RCRpXTzStvHWNQqjq1VzGXak0VSIIGPFji5GsxESwh
         v1Z5tfkrOfr+vcMAa2HIX+lx7QqLL7P5L+mvnKELHsBSiVu0eVx24bf69ZWwFcRhZEsj
         YUdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xFwkJDiOSAz1gVENAhTr1ZFgD7zV9X6Kkab3LIjZ+1A=;
        fh=rHviBDMPauft6R+HpuIE64XtcBLALhyfaauM1sXp3R8=;
        b=gx3YALsV4/Fvy7u46267WHbq9yB9ahO4/NOF31yQT/8DntsHQ9eMwYML+CwdFQlxOa
         LOwvzj9XXKu9l9Q/oqwBuJZEVzlZ1k0W3xytzSKK/3zXO6Y4cVP0i4pPCG39foUwYwCx
         9pz/PqHeJHjVR2oF9FN05hMzzqCNtF+kgj0A8t9CKx1fiEcHIsAMUk91sHjZihB76JOz
         ziLyOKUlYZFs5tE8S/lMd1u7Yr7rRc2ZnFJGYfvYPnMJgpRhuOQURRwN/qPMeOg0iRhN
         QGjoSVlzXRo7hmv2hcRaPp0ROv0GOS244LtK6XjPZHEzj2f9X+bH0/CfZoW1uDMn/RN+
         /Hjg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615423; x=1798220223; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xFwkJDiOSAz1gVENAhTr1ZFgD7zV9X6Kkab3LIjZ+1A=;
        b=omZc2d4dTT/f7twE36yfvU+lN62KF4shpolqvGA0YPu5DDANCTFewMDPQ4gzlAkSZ/
         j6LWz0+wnzlV5fPqGFMGPSGm9k2J32/822gIKwidSVF/wFx4/2vW6ihg1xfZsWKggqFr
         jfTZk+Arnm5hbLeOzs4Qt3ADXFi2APH5dRkY9tYrxworlSatODlj6JxgnPX1w8onyLrs
         rAh9ZTxm4loUTch/Ue5IPtrjKX9FjGR9Lzh0rl/zrFIUo+/DFRJBOKUJAsbpKOEvIUF2
         dgkCOfaub6t78zpeQJ7OHJPePxA5v0eUBEkUtGXjy0kWd7bxLe6y+7oNfGDSSuzelzcE
         mqgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615423; x=1798220223;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xFwkJDiOSAz1gVENAhTr1ZFgD7zV9X6Kkab3LIjZ+1A=;
        b=zDII1KuzIGHABGZPNMH1V5NIHWcGH11R9EBYjwQvf2/najZzRlACLN75MhYTeArkG7
         REOUZyXo5ZX5qS7bxPGYUIChiiMvq3+nLe9Ie8wfXgJrEnHKlLj3qjAzqnlFnt1+QRhM
         zEHq+BRBeS/rrthvrCD7H7KppsRWuyRD+uYxeIqTJf08RJZTWk0rzW1eaVruAAXl7GTm
         zPM4WGymxusUWZ8tqjPaBDPr0vDqcghqPU3F2J3AfYPy2hfFvRK4Y+49aKLDUqOvHeza
         LODay6wXiAcXP9vYcdeRbF/0Imb22BZV1jbu+7lqD4CXLta247EXvAiJGGvNTrrIoGc2
         Fi1Q==
X-Forwarded-Encrypted: i=1; AL+hErFzLjQtz7/xMAlB6cpz2y7JSnzidEccdkPcE865BqP5r3o4OsI/WgRQLpG/7w+cZ5eV7kcJcORVL2vm/cY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHgb5rPS8DrRJjrF+G9f7R1as1Men9NPnwhK2hhljhjaFqSLRlC
	SWuAy0m3SZYzenpUTPq/jxMFO9EL7kFHcWI25Es3XavrXjlLGR1Vil5+FE3N5wG21J+2JC3KpQm
	tCVZ87XJ2nB2KRpwVDjY/m9PMrguokDU=
X-Gm-Gg: AZFdTZdQLSUXpocz/j/IJj5JpBzL1VrGxGWiaE9YRfAi2fvdPdG4cVwZ8rZeltaVQ5j
	Lh9IkqLwKzKwSR077qrGjjfh1G0DHKrwdq6zNo20mFewOzpKP8TLg9ddtgjgAzMbOHCH7n2jhTt
	MFcsgjwCy1fRWcuNzLCh6/ibt06d6u0xxLmkxhreOELmvJwW0syh5fvku8TnuFsgLundDWTFgWo
	WOQjwYZUzQ/2/77v7LoDUe+pAMKh7oYe050I33f4L6z/iYehSQ8CCuDPrKh7jmrrXGpXUWL7r2K
	a6naxmNXg6VRVgIgZNxsYkhPktk968rHlFtiBuV4Nxnl1YJVDPXhsTUkrvMDyADx+dJti0EAL4a
	c2CxFdKD1Toi5rfTz8NOm18m7cwcuDRNhBGtZmnhc8WoCSt7AfiXeJMKWptP5rV+dxtSIfPYrpt
	GnfMqpPeChTTpn
X-Received: by 2002:a17:907:3d8c:b0:c53:6d61:66a4 with SMTP id
 a640c23a62f3a-c56a36fe8e1mr519261266b.39.1797615423209; Fri, 18 Dec 2026
 09:37:03 -0800 (PST)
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
From: Serhii Pylypchuk <sergiydjan@gmail.com>
Date: Fri, 18 Dec 2026 18:36:50 +0100
X-Gm-Features: Aa3M54oiZ2mGlMvV_qprES_4wwnxCjwBPmwHdBHmHueMEmv-a6nyMyFCrl5W0sg
Message-ID: <CAM6ZSYz21AxDSO5_vFDi=JFoaXTdwsWwPnPT+R=G9dbvJD=CWQ@mail.gmail.com>
Subject: [BUG] misc: ibmvmc: copy_from_user() called under spin_lock_irqsave()
 in ibmvmc_write()
To: Brad Warrum <bwarrum@linux.ibm.com>, Ritu Agarwal <rituagar@linux.ibm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry if it is a duplicate, the first email was filtered out :-(

Hi,

While auditing drivers/misc/ibmvmc.c on mainline (commit 93204efc9), I
noticed that ibmvmc_write() acquires spin_lock_irqsave(&hmc->lock, flags)
at line 1062 and holds it until out: at line 1142, while calling
copy_from_user() and mark_inode_dirty() inside the critical section:

  drivers/misc/ibmvmc.c:1062:
      spin_lock_irqsave(&hmc->lock, flags);
      ...
  drivers/misc/ibmvmc.c:1112-1128:
      while (c > 0) {
          bytes = min_t(size_t, c, vmc_buffer->size);

          bytes -= copy_from_user(buf, p, bytes);
          if (!bytes) {
              ret = -EFAULT;
              goto out;
          }
          c -= bytes;
          p += bytes;
      }
      if (p == buffer)
          goto out;

      inode = file_inode(file);
      inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
      mark_inode_dirty(inode);
      ...
  drivers/misc/ibmvmc.c:1142:
      spin_unlock_irqrestore(&hmc->lock, flags);

Two issues in this path:

1. copy_from_user() may fault and sleep, which is invalid while holding
   hmc->lock with interrupts disabled ("BUG: sleeping function called
   from invalid context" / deadlock). mark_inode_dirty() is also called
   under the same spinlock.
2. Inside the while (c > 0) loop, `buf` is never incremented by `bytes`.
   If copy_from_user() makes partial progress or copies multiple chunks,
   the next iteration overwrites `buf` starting at offset 0.

Suggested direction: copy user data into a kernel buffer before taking
hmc->lock (or drop/reacquire hmc->lock around copy_from_user() while
keeping vmc_buffer reserved), move mark_inode_dirty() outside the lock,
and advance `buf += bytes` in the loop.

(Found via a local static analysis tool; not tested on hardware.)

Best regards,
Serhii Pylypchuk

